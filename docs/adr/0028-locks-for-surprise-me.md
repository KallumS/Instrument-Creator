# 0028. Parts can be locked against Surprise Me

- Status: Accepted
- Date: 2027-01-01

## Context

Surprise Me replaced all twelve choices, so a part worth keeping was lost with
the rest. An outside review suggested locks and the user asked for them.

## Decision

- **Lock** in a part's picker, beside Done. It reads **Locked**, and is blue,
  while it's on; the part's label shows a padlock.
- A lock keeps the part's material too. The coupler, radiator and resonator
  share one material, so a lock on any of the three keeps it.
- Only Surprise Me heeds locks: a preset, a click, scrolling and automation
  still change a locked part.
- **Options → Unlock Every Part**, there only while something is locked. It is
  after the themes, so no menu number before it moved.
- `part_lock`, a bit for each part, is saved in `@serialize` after the other
  window preferences. It isn't a slider: the sliders are parameters of the
  plugins and of Kalibre's device.

## Consequences

With every part locked Surprise Me changes nothing. An older project opens
with nothing locked.
