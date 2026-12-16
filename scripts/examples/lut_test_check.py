"""
Check a design built from designs/specs/lut_test.json on the board.

    ~/anaconda3/envs/py315_intel/bin/python lut_test_check.py HOST [FPG]

(FPG is uploaded and programmed when given.) The design has
  * sine_lut (tone_bin 16, amplitude 12000) writing every clock into lutbram (simple_bram_intel, 1024 x 16 bit),
  * cos_lut  (same settings) captured by snap_cos,
  * a 1-bit toggle counter through edge_detect_new (rising) captured by snap_edge.
The tones have period 64 samples, which divides the 1024-word buffer, so a free-running capture is a
fixed pattern at some unknown phase: this checks that the words equal the RTL's own arithmetic (the ROM
parsed from cos_lut.v, quadrant mapping, rounding) at some offset, exactly. Two 16-bit samples share a 32-bit AXI word
(big-endian on the wire), the earlier sample in the low half: see halfwords().
"""
import os
import re
import sys
import time

import numpy as np

HDL = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'scilab_library', 'hdl_sources')
AMP, STEP, N = 12000, 16, 1024


def rom():
    txt = open(os.path.join(HDL, 'cos_lut', 'cos_lut.v')).read()
    r = {int(a): int(v) for a, v in re.findall(r"9'd(\d+): rom_value = 16'sd(\d+);", txt)}
    assert len(r) == 257, len(r)
    return r


def signed_rom(phase, r):
    q, pq = (phase >> 8) & 3, phase & 255
    v = r[pq if q % 2 == 0 else 256 - pq]
    return -v if q >= 2 else v


def cos_model(r):
    out = []
    for k in range(N // STEP):
        s = signed_rom((256 + STEP * k) & 1023, r) * AMP
        out.append(-((-s + 16384) >> 15) if s < 0 else (s + 16384) >> 15)
    return np.array(out)


def sine_model(r):
    out = []
    for k in range(N // STEP):
        s = signed_rom((STEP * k) & 1023, r) * AMP
        out.append(-((-s + 16384) >> 15) if s < 0 else (s + 16384) >> 15)
    return np.array(out)


def halfwords(raw):
    """16-bit samples from bytes read over KATCP: 32-bit big-endian words, earlier sample in the low half."""
    w = np.frombuffer(raw, dtype='>u4')
    return np.stack([w & 0xffff, w >> 16], axis=1).reshape(-1)


def s16(words):
    w = np.asarray(words, dtype=np.int64) & 0xffff
    return np.where(w >= 0x8000, w - 0x10000, w)


def match(captured, model):
    """Offset at which the captured series equals the periodic model exactly (or the best offset and its worst error)."""
    p = len(model)
    n = len(captured)
    best = None
    for off in range(p):
        ref = model[(np.arange(n) + off) % p]
        err = np.abs(captured - ref).max()
        if best is None or err < best[1]:
            best = (off, err)
    return best


def snap(fpga, name, width_bytes, dtype):  # dtype None: 16-bit halfwords
    fpga.write_int(name + '_ctrl', 0)
    fpga.write_int(name + '_ctrl', 5)
    time.sleep(0.2)
    if fpga.read_uint(name + '_status') >> 31:
        print('%s: still running' % name)
    raw = fpga.read(name + '_bram', width_bytes * N)
    return halfwords(raw) if dtype is None else np.frombuffer(raw, dtype=dtype)


def main():
    import casperfpga
    host = sys.argv[1]
    fpga = casperfpga.CasperFpga(host)
    if len(sys.argv) > 2:
        fpga.upload_to_ram_and_program(sys.argv[2])
    else:
        fpga.get_system_information()
    r = rom()
    ok = True

    cs = s16(snap(fpga, 'snap_cos', 2, None))
    off, err = match(cs, cos_model(r))
    print('cos_lut  snapshot: max |error| %d LSB at offset %d; range %d..%d' % (err, off, cs.min(), cs.max()))
    ok &= err == 0

    bram = s16(halfwords(fpga.read('lutbram', 2 * N)))
    off, err = match(bram, sine_model(r))
    print('sine_lut lutbram:  max |error| %d LSB at offset %d; range %d..%d' % (err, off, bram.min(), bram.max()))
    ok &= err == 0

    e = snap(fpga, 'snap_edge', 1, 'u1')
    alt = bool(np.all(e[1:] != e[:-1]))
    print('edge_detect_new:   values %s, alternating %s, ones %d of %d' % (sorted(set(e.tolist())), alt, int(e.sum()), N))
    ok &= alt and set(e.tolist()) <= {0, 1} and int(e.sum()) == N // 2

    print('PASS' if ok else 'FAIL')
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
