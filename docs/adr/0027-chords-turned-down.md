# 0027. Chords are turned down by the notes sounding

- Status: Accepted
- Date: 2027-01-01

## Context

Since 1.4 Poly really plays chords. Eight equal notes carry eight times the
power of one, about 9 dB, so a level set for single notes jumped on chords and
leant on the limiter. The user asked for chords to be turned down.

## Decision

- One gain on the sum of the voices, before the coupler and the radiator's
  saturation: `chord_g`, heading for `N^-0.35`.
- N is the number of notes *sounding*, by each one's share of the power:
  `(Σp)² / Σp²` with `p = V_LVLF²`. Eight equal notes are 8; one note beside
  seven faint tails is 1. A plain count would duck a new note under tails
  nobody hears.
- Worked out every 16 samples; down in 3 ms, back up in 200 ms.
- With one voice N is exactly 1, so a single note is sample-identical to 1.4
  and the loudness trims (ADR 0011) stand.

## Alternatives

- `N^-0.5` keeps the power of a chord constant, but left four-note chords a
  median 2 LU *quieter* than one note. `N^-0.25` left eight 5 LU louder.
- Turning every note down leaves the jump as it was.
- A fixed gain per note at its start makes a chord's first note loudest.

## Consequences

A held note dips a little when others join it, and comes back when they stop.
Over all 216 energy × exciter × element combinations, against the median of
three single notes (C3, B3, C5), loudest 400 ms: eight notes went from a median
8.8 LU louder than one to 3.6, four from 3.6 louder to 0.2 quieter. Eight notes
reach the limiter in 41 combinations, from 96. Combinations whose notes differ a lot
in level still jump (up to 16 LU).
`play_check.py` holds chords to a range of one note's loudness.
