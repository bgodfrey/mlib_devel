"""
Check the capture of designs built from scripts/examples/fft_test.json.

The design feeds a 64-point wideband real FFT (4 inputs per clock, 18 bits, shift 0) with
the ramp x[n] = n, n = 0..63, repeated every frame (16 clocks of 4 samples: lane k carries
x[4t + k] at clock t). Four snapshots capture the two complex outputs, so the captured
series are periodic with period 16 and equal, up to where the capture starts, to
    snap_re0 = Re X[2t]    snap_im0 = Im X[2t]    (out0_0)
    snap_re1 = Re X[2t+1]  snap_im1 = Im X[2t+1]  (out0_1)
for t = 0..15, if the outputs come out in natural order.

Usage, with the .fpg loaded and `fpga` a casperfpga.CasperFpga:

    exec(open('check_fft_test.py').read())      # or: import fft_test_check
    caps = capture(fpga)                        # arms the four snapshots and reads them
    report(caps)

`report` tries each capture against the expected series at every start offset and prints
the best match (largest error in LSB), and also tries the conjugate and the swapped-lane
orderings, so a different convention shows up as a clear match instead of a puzzle.
"""
import time

import numpy as np

N = 64
FRAME = N // 4                      # clocks per frame
NAMES = ['snap_re0', 'snap_im0', 'snap_re1', 'snap_im1']


def expected(sign=-1):
    """X[k] for k = 0..31 of x[n] = n; sign = -1 is the usual e^{-j...} convention."""
    n = np.arange(N)
    k = np.arange(N // 2)
    return (n[None, :] * np.exp(sign * 2j * np.pi * np.outer(k, n) / N)).sum(axis=1)


def sign_extend(words, bits=18):
    w = np.asarray(words, dtype=np.int64) & ((1 << bits) - 1)
    return np.where(w >= 1 << (bits - 1), w - (1 << bits), w)


def capture(fpga, nwords=1024, settle=0.2):
    """Arm each snapshot (ctrl 0 then 7: enable edge, trigger now, write every cycle) and read it."""
    for nm in NAMES:
        fpga.write_int(nm + '_ctrl', 0)
        fpga.write_int(nm + '_ctrl', 7)
    time.sleep(settle)
    caps = {}
    for nm in NAMES:
        status = fpga.read_uint(nm + '_status')
        if status >> 31:
            print('%s: still running (status %#x)' % (nm, status))
        raw = np.frombuffer(fpga.read(nm + '_bram', 4 * nwords), dtype='>u4')
        caps[nm] = sign_extend(raw)
    return caps


def best_offset(series, ref):
    """Offset 0..FRAME-1 at which the periodic series best matches ref; returns (offset, max |error|)."""
    best = None
    for r in range(FRAME):
        w = series[r:r + FRAME * (len(series) // FRAME - 1)].reshape(-1, FRAME)
        err = np.abs(w - ref[None, :]).max()
        if best is None or err < best[1]:
            best = (r, err)
    return best


def variants():
    """Candidate (name, reference series for re0, im0, re1, im1)."""
    out = []
    for sign, label in ((-1, 'X = sum x e^{-j..}'), (+1, 'conjugate')):
        X = expected(sign)
        even, odd = X[0::2], X[1::2]
        out.append((label, [even.real, even.imag, odd.real, odd.imag]))
        out.append((label + ', lanes swapped', [odd.real, odd.imag, even.real, even.imag]))
    return out


def report(caps):
    for nm in NAMES:
        s = caps[nm]
        print('%s: first 8 = %s' % (nm, s[:8]))
        # periodic with period 16? (the capture should repeat every frame)
        print('    periodic with period %d: %s' % (FRAME, bool((s[FRAME:] == s[:-FRAME]).all())))
    print()
    results = []
    for label, refs in variants():
        errs = [best_offset(caps[nm], np.round(ref))[1] for nm, ref in zip(NAMES, refs)]
        results.append((max(errs), label, errs))
    for worst, label, errs in sorted(results):
        print('%-40s worst error %8.1f LSB   (per capture: %s)' % (label, worst, ['%.1f' % e for e in errs]))
    worst, label, _ = min(results)
    print()
    print('best: %s, worst error %.1f LSB' % (label, worst))
    print('PASS (within 8 LSB)' if worst <= 8 else 'no variant matches within 8 LSB; check the raw data above')


def selftest():
    """Check this script on synthetic captures (no board needed)."""
    X = expected()
    refs = [X[0::2].real, X[0::2].imag, X[1::2].real, X[1::2].imag]
    caps = {}
    for off, (nm, ref) in enumerate(zip(NAMES, refs)):
        s = np.tile(np.round(ref).astype(np.int64), 64)[off * 3:][:1024]
        caps[nm] = s
    report(caps)


if __name__ == '__main__':
    import sys
    if '--selftest' in sys.argv:       # only when asked; exec() in IPython also sets __name__
        selftest()
