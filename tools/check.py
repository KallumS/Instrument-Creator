"""Stability sweep: nothing may blow up, anywhere.

    python3 tools/check.py            # every energy x exciter x element at 44.1/48/96 kHz,
                                      # then slider extremes and every part on a few instruments

A case fails on a render that did not happen, silence, a non-finite sample, or
a runaway: energy that keeps growing after the key is released (late tail louder
than early tail), or a tail still loud long after release. It must report 0
failure(s). Cases run side by side, on all but two of the processor's cores.
"""
import os
import sys
from concurrent.futures import ThreadPoolExecutor
import numpy as np
from analyse import *

failures = 0
quietest = (0.0, "")
SILENT = -80   # dBFS, the loudest sample: quieter than this is no instrument


def measure(case):
    """One case: (label, what is wrong or None, peak in dB, CPU %)."""
    s, sr, label = case
    ev = note(48, 0.0, 0.8) + note(60, 0.2, 1.0, 127) + note(72, 0.4, 1.0, 40)
    try:
        y, cpu = render(s, ev, 2.6, sr)
    except RenderError as e:
        return label, f"not rendered: {e}", None, 0
    if not np.all(np.isfinite(y)):
        return label, "not finite", None, cpu
    m = y.mean(axis=1)
    n = int(0.25 * sr)
    early = np.sqrt(np.mean(m[int(1.1 * sr):int(1.1 * sr) + n] ** 2))
    late = np.sqrt(np.mean(m[-n:] ** 2))
    tail = 20 * np.log10(late + 1e-12)
    peak = 20 * np.log10(np.abs(y).max() + 1e-12)
    wrong = [w for w, bad in ((f"silent ({peak:.0f} dB)", peak < SILENT),
                              (f"runaway (tail {tail:.0f} dB)", late > 1.05 * early + 1e-5),
                              (f"still loud (tail {tail:.0f} dB)", tail > -45)) if bad]
    return label, ", ".join(wrong) or None, peak, cpu


def run_all(cases):
    """Measure every case, print the failures in order; returns the worst CPU."""
    global failures, quietest
    worst = 0
    with ThreadPoolExecutor(max(1, (os.cpu_count() or 2) - 2)) as pool:
        for (s, sr, _), (label, wrong, peak, cpu) in zip(cases, pool.map(measure, cases)):
            worst = max(worst, cpu)
            if peak is not None:
                quietest = min(quietest, (peak, label))
            if wrong:
                failures += 1
                print(f"FAIL {label} sr={sr}: {wrong}", flush=True)
    return worst


worst = 0
# every combination, new and fully aged
cases = []
for age in (0, 100):
    for en in range(6):
        for ex in range(6):
            for el in range(6):
                cases.append(({1: en, 2: ex, 3: el, 23: age}, 48000, f"age {age} {ENERGY[en]}/{EXCITER[ex]}/{ELEMENT[el]}"))
worst = max(worst, run_all(cases))
print(f"age sweep: done, {failures} failure(s) so far", flush=True)
for sr in (44100, 96000):
    cases = []
    for en in range(6):
        for ex in range(6):
            for el in range(6):
                cases.append(({1: en, 2: ex, 3: el}, sr, f"{ENERGY[en]}/{EXCITER[ex]}/{ELEMENT[el]}"))
    worst = max(worst, run_all(cases))
    print(f"sr {sr}: done, {failures} failure(s) so far", flush=True)

extremes = [{13: 0}, {13: 100}, {14: 25}, {14: 400}, {15: -100}, {15: 100}, {16: 10}, {16: 400},
            {17: 2}, {17: 50}, {18: 0}, {18: 100}, {19: 1}, {21: 100}, {21: -100}, {22: 12},
            {23: 50}, {23: 100}, {23: 100, 13: 100, 16: 400}]
insts = [{1: 0, 2: 0, 3: 5}, {1: 1, 2: 3, 3: 0}, {1: 0, 2: 1, 3: 2}, {1: 4, 2: 2, 3: 3}, {1: 5, 2: 3, 3: 1}, {1: 0, 2: 3, 3: 4}]
cases = []
for inst in insts:
    for e in extremes:
        cases.append(({**inst, **e}, 48000, f"{inst} {e}"))
    for sl, cnt in ((4, 31), (5, 5), (6, 31), (7, 4), (8, 4), (9, 5), (10, 4), (11, 5), (12, 5)):
        for k in range(cnt):
            cases.append(({**inst, sl: k}, 48000, f"{inst} {{{sl}: {k}}}"))
worst = max(worst, run_all(cases))
print(f"quietest: {quietest[1]}, peak {quietest[0]:.0f} dB")
print(f"extremes: done. worst CPU {worst:.1f}%")
print(f"\nsweep: {failures} failure(s)")
sys.exit(1 if failures else 0)
