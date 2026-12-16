"""
Check a design built from scripts/examples/fft_test2.json.

Eight snapshots, all started by frame-start pulses: snap_in0..3 capture the four input lanes of
a 64-point wideband real FFT (4 samples per clock), triggered by the sync that goes to the FFT,
and snap_re0, snap_im0, snap_re1, snap_im1 capture its two complex outputs, triggered by its
sync_out. So the four inputs are aligned with each other, and so are the four outputs; each
group differs from the FFT's frame start only by the snapshot's own small, fixed skew.

The wideband FFT's unscrambler needs a sync every ORDER * 2^(F - NI) cycles; for 64 points and
4 inputs that is 4 * 16 = 64 cycles, i.e. four frames of 16 clocks. So the counters count
0..255 (lane k carries 4t + k at clock t, t = 0..63) and the sync comes once per 64 clocks:
frame j of a period is the ramp 64j .. 64j + 63. This check does not assume that: for each
frame it takes the captured input, computes the software FFT of it and compares with the
captured output, so it tests the FFT itself. It also says whether the input was the intended
ramp.

    exec(open('.../fft_test2_check.py').read())
    caps = capture(fpga)
    report(caps)
"""
import time

import numpy as np

N = 64
FRAME = N // 4                      # clocks per frame
NFRAMES = 4                         # frames per sync period (the unscrambler's ORDER)
IN = ['snap_in%d' % k for k in range(4)]
OUT = ['snap_re0', 'snap_im0', 'snap_re1', 'snap_im1']


def sign_extend(words, bits=18):
    w = np.asarray(words, dtype=np.int64) & ((1 << bits) - 1)
    return np.where(w >= 1 << (bits - 1), w - (1 << bits), w)


def capture(fpga, nwords=1024, settle=0.3):
    """Arm all eight (ctrl 0 then 5: enable edge + write every cycle, wait for the trigger) and read them."""
    for nm in IN + OUT:
        fpga.write_int(nm + '_ctrl', 0)
        fpga.write_int(nm + '_ctrl', 5)
    time.sleep(settle)
    caps = {}
    for nm in IN + OUT:
        status = fpga.read_uint(nm + '_status')
        if status >> 31:
            print('%s: still running (status %#x): no trigger yet?' % (nm, status))
        caps[nm] = sign_extend(np.frombuffer(fpga.read(nm + '_bram', 4 * nwords), dtype='>u4'))
    return caps


def fft_of(x):
    n = np.arange(N)
    k = np.arange(N // 2)
    return (np.asarray(x)[None, :] * np.exp(-2j * np.pi * np.outer(k, n) / N)).sum(axis=1)


def window(series, r):
    """FRAME consecutive clocks starting r clocks into the capture (the series repeats every PERIOD)."""
    r %= PERIOD
    return np.concatenate([series[r:r + FRAME], series[PERIOD:PERIOD + FRAME]])[:FRAME] if r + FRAME > len(series) \
        else series[r:r + FRAME]


def input_frame(caps, r):
    """x[4t + k] = lane k at clock t, for the window starting r clocks after the trigger."""
    lanes = [window(caps[nm], r) for nm in IN]
    return np.array([lanes[k][t] for t in range(FRAME) for k in range(4)])


def output_match(caps, X, r):
    """Largest |error| (LSB) of the captured outputs against spectrum X, window r clocks after the trigger."""
    ev, od = X[0::2], X[1::2]
    refs = [ev.real, ev.imag, od.real, od.imag]
    return max(np.abs(window(caps[nm], r) - np.round(ref)).max() for nm, ref in zip(OUT, refs))


PERIOD = FRAME * NFRAMES


def report(caps):
    for nm in IN + OUT:
        s = caps[nm]
        print('%-8s first 16: %s   periodic (%d): %s' % (nm, s[:FRAME], PERIOD,
                                                        bool((s[PERIOD:] == s[:-PERIOD]).all())))
    print()
    ramps = [np.arange(N) + N * j for j in range(NFRAMES)]
    # a capture starts a few clocks after the trigger, so a frame can start anywhere in the period
    spectra = {}
    for r_in in range(PERIOD):
        for j in range(NFRAMES):
            x = input_frame(caps, (r_in + FRAME * j) % PERIOD)
            spectra[r_in, j] = (x, fft_of(x))
    best = None
    for r_in in range(PERIOD):
        ramp_ok = all((spectra[r_in, j][0] == ramps[j]).all() for j in range(NFRAMES))
        for r_out in range(PERIOD):
            worst = max(output_match(caps, spectra[r_in, j][1], (r_out + FRAME * j) % PERIOD)
                        for j in range(NFRAMES))
            # every rotation of the frames is self-consistent; among equal errors prefer the one
            # where the input is the intended ramp
            if best is None or (worst, not ramp_ok) < (best[0], not best[3]):
                best = (worst, r_in, r_out, ramp_ok)
    e, r_in, r_out, ramp_ok = best
    print('frame starts %d (inputs) and %d (outputs) clocks after the capture began' % (r_in, r_out))
    print('inputs are the intended ramps 0..255 in four frames: %s' % ramp_ok)
    for j in range(NFRAMES):
        x, X = spectra[r_in, j]
        print('  frame %d input x[0..7] = %s   output error %.1f LSB'
              % (j, x[:8], output_match(caps, X, (r_out + FRAME * j) % PERIOD)))
    print('worst error over the four frames: %.1f LSB' % e)
    print('PASS (within 8 LSB)' if e <= 8 else 'FAIL: the output is not the FFT of the captured input')


def selftest():
    """Synthetic captures with a known skew: check this script without a board."""
    x = np.arange(N * NFRAMES)
    caps = {}
    for k, nm in enumerate(IN):
        caps[nm] = np.tile(x[k::4], 1024 // PERIOD + 1)[1:1025]
    cols = [[], [], [], []]
    for j in range(NFRAMES):
        X = fft_of(np.arange(N) + N * j)
        for c, v in zip(cols, (X[0::2].real, X[0::2].imag, X[1::2].real, X[1::2].imag)):
            c.append(np.round(v).astype(np.int64))
    for nm, c in zip(OUT, cols):
        caps[nm] = np.tile(np.concatenate(c), 1024 // PERIOD + 1)[2:1026]
    report(caps)


if __name__ == '__main__':
    import sys
    if '--selftest' in sys.argv:
        selftest()
