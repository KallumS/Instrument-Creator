"""Playing checks: chords, repeats, the pedal, Mono, Play C4, changes mid-note.

    python3 tools/play_check.py                  # seconds; must say "all checks passed"
    python3 tools/play_check.py other.jsfx       # the same checks on another copy

Watches the voices themselves (tools/play.cpp) as well as the sound, so a chord
that plays one note, or a note that never ends, fails.
"""
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

import numpy as np

import analyse
from analyse import PLUGIN, cents, hz, pitch

PLAY = os.path.join(analyse.HERE, "build", "play")
FX = sys.argv[1] if len(sys.argv) > 1 else PLUGIN
SR = 48000
REED = {1: 0, 2: 0, 3: 5, 5: 1, 23: 0}            # breath, reed, air column: sustains
STRUCK = {1: 4, 2: 2, 3: 2, 5: 1, 23: 0}          # hammer on a bar: rings and dies
CHORD = [48, 52, 55, 59, 62, 65, 69, 72]
ON, GATE, HELD, NOTE, REL, CENTS = range(6)


class Take:
    def __init__(self, sliders, events, secs):
        with tempfile.TemporaryDirectory() as tmp:
            ev, out = os.path.join(tmp, "ev"), os.path.join(tmp, "out")
            with open(ev, "w") as f:
                f.writelines("%f %d %d %d\n" % e for e in events)
            r = subprocess.run([PLAY, FX, out, str(SR), str(secs), ev] + [f"{k}={v}" for k, v in sliders.items()],
                               capture_output=True, text=True, timeout=120)
            if r.returncode not in (0, 5):
                raise RuntimeError(f"play stopped with code {r.returncode}: {r.stderr.strip()}")
            self.y = np.fromfile(out, dtype=np.float32).reshape(-1, 2)
        rows = [l.split() for l in r.stdout.splitlines()]
        self.t = np.array([float(l[0]) for l in rows])
        self.v = np.array([[[float(x) for x in c.split(",")] for c in l[1:]] for l in rows])

    def at(self, t):
        return self.v[min(np.searchsorted(self.t, t), len(self.t) - 1)]

    def keyed(self, t):
        """Notes whose key (or Play C4) is still down."""
        return sorted(int(v[NOTE]) for v in self.at(t) if v[ON] and v[GATE])

    def driven(self, t):
        """Notes still being kept going, by a key or by the pedal."""
        return sorted(int(v[NOTE]) for v in self.at(t) if v[ON] and (v[GATE] or v[HELD] or v[REL] == 0))

    def rms(self, a, b):
        m = self.y[int(a * SR):int(b * SR)]
        return 20 * np.log10(np.sqrt(np.mean(m ** 2)) + 1e-12)

    def finite(self):
        return bool(np.all(np.isfinite(self.y)))


def on(t, *notes):
    return [(t, 0x90, n, 100) for n in notes]


def off(t, *notes):
    return [(t, 0x80, n, 0) for n in notes]


def pedal(t, down):
    return [(t, 0xB0, 64, 127 if down else 0)]


def move(t, slider, value):
    return [(t, 0, slider, value)]


def press(t):
    return [(t, 1, 0, 0)]


checks = []


def check(name):
    return lambda f: checks.append((name, f)) or f


def same(got, want):
    assert got == want, f"got {got}, expected {want}"


for count in (1, 2, 4, 8):
    @check(f"a chord of {count} sounds {count} notes, then stops")
    def _(count=count):
        c = CHORD[:count]
        k = Take(REED, on(0.1, *c) + off(1.0, *c), 4)
        same(k.keyed(0.9), c)
        same(k.driven(1.1), [])
        assert k.rms(0.5, 0.9) > -50, f"silent: {k.rms(0.5, 0.9):.0f} dB"
        assert k.rms(3.5, 4) < -70, f"still sounding: {k.rms(3.5, 4):.0f} dB"


@check("every note of a chord is in the sound")
def _():
    c = [48, 55, 64, 71]

    def level(k, n):
        x = k.y[int(0.6 * SR):int(1.6 * SR)].mean(axis=1)
        s = np.abs(np.fft.rfft(x * np.hanning(len(x))))        # 1 Hz a bin
        return 20 * np.log10(s[int(hz(n) * 0.98):int(hz(n) * 1.02) + 2].max() + 1e-12)
    whole = Take(REED, on(0.1, *c), 1.7)
    for n in c:
        rest = Take(REED, on(0.1, *[m for m in c if m != n]), 1.7)
        d = level(whole, n) - level(rest, n)
        assert d > 10, f"note {n} adds only {d:.1f} dB at its own pitch"


@check("a ninth note takes the oldest one's place")
def _():
    ev = sum((on(0.1 + 0.05 * i, n) for i, n in enumerate(CHORD)), [])
    same(Take(REED, ev + on(0.8, 76), 1.2).keyed(1.0), CHORD[1:] + [76])


@check("a new note takes a released voice before a held one")
def _():
    ev = sum((on(0.1 + 0.05 * i, n) for i, n in enumerate(CHORD)), [])
    same(Take(STRUCK, ev + off(0.7, CHORD[4]) + on(0.71, 76), 1.0).keyed(0.8), sorted(CHORD[:4] + CHORD[5:] + [76]))


@check("a note repeated twelve times all lets go")
def _():
    ev = sum((on(0.1 + 0.1 * i, 60) + off(0.17 + 0.1 * i, 60) for i in range(12)), [])
    k = Take(REED, ev, 5)
    same(k.keyed(1.22), [60])
    same(k.driven(1.4), [])
    assert k.rms(4.5, 5) < -70


for mode, name, want in ((0, "Poly", CHORD[:4]), (1, "Mono", [CHORD[3]])):
    @check(f"the pedal holds notes and lets them go ({name})")
    def _(mode=mode, want=want):
        c = CHORD[:4]
        k = Take({**REED, 19: mode}, pedal(0.05, 1) + sum((on(0.1 + 0.05 * i, n) for i, n in enumerate(c)), [])
                 + off(0.6, *c) + pedal(1.5, 0), 4)
        same(k.driven(1.4), want)
        same(k.driven(1.6), [])
        assert k.rms(3.5, 4) < -70


for a, b, name in ((0, 1, "Poly to Mono"), (1, 0, "Mono to Poly")):
    for ped in (0, 1):
        @check(f"{name} during a chord leaves nothing sounding{', pedal down' if ped else ''}")
        def _(a=a, b=b, ped=ped):
            k = Take({**REED, 19: a}, pedal(0.05, ped) + on(0.1, *CHORD) + move(0.6, 19, b) + off(1.0, *CHORD)
                     + pedal(1.1, 0) + on(3.5, 60) + off(4.0, 60), 6)
            same(k.driven(1.05), [])
            same(k.driven(1.2), [])
            assert k.rms(3, 3.4) < -70, f"still sounding: {k.rms(3, 3.4):.0f} dB"
            same(k.keyed(3.9), [60])                          # and it still plays
            same(k.driven(4.1), [])


for mode in (0, 1):
    m = "Mono" if mode else "Poly"

    @check(f"Play C4 leaves a held C4 alone ({m})")
    def _(mode=mode):
        k = Take({**REED, 19: mode}, on(0.1, 60) + press(0.5) + off(2.5, 60), 4.5)
        same(k.keyed(2.4), [60])
        assert k.rms(2, 2.4) > -50
        same(k.driven(2.6), [])

    @check(f"letting go of C4 leaves Play C4 alone, and it ends ({m})")
    def _(mode=mode):
        k = Take({**REED, 19: mode}, on(0.1, 60) + press(0.5) + off(0.8, 60), 4)
        same(k.keyed(1.5), [60])
        same(k.driven(2), [])
        assert k.rms(3.5, 4) < -70


for fc in range(5):
    @check(f"Mono returns to a held note at its own tuning, aged (frequency control {fc})")
    def _(fc=fc):
        s = {**REED, 9: fc, 19: 1, 23: 100}
        k = Take(s, on(0.1, 60) + on(0.6, 67) + off(1.1, 67), 1.6)
        first, other, back = (k.at(t)[0][CENTS] for t in (0.5, 1.0, 1.5))
        assert first != other, "Age did not detune these notes: the check proves nothing"
        if fc != 4:                                           # Key always starts afresh
            assert abs(first - back) < 0.001, f"{first} cents, then {back}"


@check("one note is in tune, and lasts as long as its key")
def _():
    for n in (48, 60, 72):
        k = Take({**REED, 10: 3, 19: 0}, on(0.1, n) + off(1.5, n), 4)
        f, _ = pitch(k.y[int(0.8 * SR):int(1.4 * SR)].mean(axis=1))
        assert abs(cents(f, hz(n))) < 25, f"note {n}: {cents(f, hz(n)):.0f} cents out"
        assert k.rms(1.2, 1.45) - k.rms(3.5, 4) > 30


@check("changing every part during a chord neither breaks nor sticks")
def _():
    ev = on(0.1, *CHORD[:4]) + off(2.5, *CHORD[:4])
    for i, (sl, v) in enumerate(((1, 4), (2, 3), (3, 0), (4, 5), (5, 3), (6, 8), (7, 2), (8, 1), (9, 3), (10, 1), (11, 2), (12, 4), (1, 0), (3, 2))):
        ev += move(0.3 + 0.1 * i, sl, v) + on(0.35 + 0.1 * i, 74) + off(0.38 + 0.1 * i, 74)
    k = Take(REED, ev, 5)
    assert k.finite(), "not finite"
    same(k.driven(2.6), [])


@check("eight notes at once never pass full scale")
def _():
    for s in (REED, STRUCK, {1: 1, 2: 3, 3: 0}, {1: 5, 2: 3, 3: 1}):
        k = Take(s, [(0.1, 0x90, n, 127) for n in CHORD], 2)
        assert k.finite() and np.abs(k.y).max() <= 1, f"peak {np.abs(k.y).max()}"


def loudest(k):
    return max(analyse.lufs(k.y[int(t * SR):int((t + 0.4) * SR)]) for t in np.arange(0.1, 1.5, 0.1))


for s, name in ((REED, "reed"), (STRUCK, "struck bar"), ({1: 1, 2: 3, 3: 0}, "bowed string"), ({1: 2, 2: 2, 3: 0}, "struck string")):
    @check(f"a chord is not much louder than one note ({name})")
    def _(s=s):
        one = np.median([loudest(Take(s, on(0.1, n), 2)) for n in (48, 60, 72)])
        for c, lo, hi in ((CHORD[:4], -4, 6.5), (CHORD, -2, 8)):
            d = loudest(Take(s, on(0.1, *c), 2)) - one
            assert lo < d < hi, f"{len(c)} notes are {d:+.1f} LU from one"


@check("a note is as loud beside faint tails as alone")
def _():
    tails = on(0.1, *CHORD[:5]) + off(0.15, *CHORD[:5])
    alone, after = (Take(STRUCK, e + on(4, 72), 4.6).rms(4, 4.4) for e in ([], tails))
    assert abs(alone - after) < 1, f"{after - alone:+.1f} dB"


@check("a render that fails is an error, not silence")
def _():
    was = analyse.RENDER
    try:
        for bad in ("/usr/bin/false", "/usr/bin/true", "/nowhere/render"):
            analyse.RENDER = bad
            try:
                analyse.render({}, analyse.note(60, 0, 0.1), 0.2)
            except analyse.RenderError:
                continue
            raise AssertionError(f"{bad} passed as a render")
    finally:
        analyse.RENDER = was


def run(c):
    try:
        c[1]()
    except Exception as e:                                    # a crash fails its check too
        return f"{type(e).__name__}: {e}"


if __name__ == "__main__":
    with ThreadPoolExecutor(max(1, (os.cpu_count() or 2) - 2)) as pool:
        results = list(pool.map(run, checks))
    for (name, _), err in zip(checks, results):
        print(("FAIL  " + name + "\n      " + err) if err else "ok    " + name)
    bad = sum(1 for e in results if e)
    print(f"\n{bad} of {len(checks)} checks failed" if bad else f"\nall checks passed ({len(checks)})")
    sys.exit(1 if bad else 0)
