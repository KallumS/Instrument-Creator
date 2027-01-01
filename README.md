# Instrument Creator

> **This is the `plugin` branch: the VST3 and CLAP plugins.** The REAPER version lives on
> `main` and does not include any of this. Changes to the REAPER version are
> made on `main` and merged into `plugin`; `plugin` is never merged into `main`.

Build instruments that don't exist, from parts, and play them from a MIDI
keyboard in REAPER. A glass trumpet. A violin made of ice. A marimba of marble
bars, a tuba of rubber, a jelly gong.

Every instrument is described the same way real instruments are:

> **energy source → exciter → vibrating element → coupler → resonator → radiator**,
> plus four **controls**: frequency control, tuning, damping and modulation.

Pick one option for each part, pick what the element and the resonator are
made of, and play. The plugin works out how the whole thing sounds from the
physics of the parts, the same way Trombolese does for its bore and
Reverberator does for its materials.

It is a **JSFX** instrument for REAPER: one file, `Instrument-Creator.jsfx`.
No compiling, no installer.

![The Instrument Creator window](docs/window.png)

## Installing in REAPER

**With ReaPack** (easiest, and it keeps it up to date): Extensions ->
ReaPack -> Import repositories, paste
`https://raw.githubusercontent.com/KallumS/Instrument-Creator/main/index.xml`,
then Browse packages, find Instrument Creator and Install. That link only works
once this has been merged into the main branch.

**By hand:**

1. Download this repository: on its GitHub page click the green **Code**
   button, then **Download ZIP**, and unzip it.
2. In REAPER choose **Options → Show REAPER resource path in explorer/finder**.
3. Open the **Effects** folder there and copy the file
   `Instrument-Creator.jsfx` into it (a subfolder of Effects is fine). If you
   installed an older version, you can delete its `Instrument-Creator-images`
   folder: the plugin no longer uses it.
4. In the FX browser press **F5** to refresh (or restart REAPER), then search
   for **Instrument Creator**. It shows up as *JS: Instrument Creator - build
   impossible instruments from parts*.
5. Put it on a track, arm the track for recording with your MIDI keyboard as
   the input (and record monitoring on), and play. Or draw MIDI notes on the
   track.

It is an instrument, so it goes first in the FX chain and makes its own sound.
Reverberator makes a very good partner after it.

## Using it as a VST3 or CLAP plugin (Mac)

Instrument Creator also comes as a VST3 and a CLAP instrument for any DAW on
a Mac (Apple Silicon and Intel). It is the same `Instrument-Creator.jsfx`
inside, run by the same engine REAPER uses, with the same window, so it
sounds and looks the same.

1. Download `Instrument-Creator-macOS.zip` from the repository's
   **Releases** (or, for the latest build, **Actions → Plugins → the newest
   run → Artifacts**) and unzip it.
2. Follow `INSTALL.txt` inside: copy the two plugins into
   `~/Library/Audio/Plug-Ins/VST3` and `~/Library/Audio/Plug-Ins/CLAP`, then
   paste one Terminal line that clears macOS's download flag (the plugins are
   not signed with an Apple developer certificate).
3. Rescan plugins in your DAW, put **Instrument Creator** (by KallumS) on an
   instrument track and play it from a MIDI keyboard or a MIDI clip.

Every part, material and control is also a parameter your DAW can automate,
and the project remembers the whole instrument, Age and the window's
preferences included.

## Using the window

The window reads from the top: your instrument's name and the buttons, then
the controls, then the instrument itself, then a close-up of whatever you're
looking at.

- **The instrument** is drawn whole, as a line drawing, and redrawn every
  time you change a part. Each part is labelled above or below it, with a
  line to the part. The colours tell you the kind of part: orange for the
  energy source and exciter, blue for the vibrating element, green for the
  resonator, coupler and radiator, purple for the four controls.
- **How it's built depends on the coupler.** A mouthpiece or a windway joins
  everything end to end, like a wind instrument. A bridge or a soundpost
  holds the strings, bars or tines over the body, like a guitar, a marimba or
  a music box. The controls sit where they act: tone holes and frets on the
  element, the tuning at its end, a mute or a hand in the bell, pedals
  underneath.
- **To change a part**, click it, or its label. A panel opens beside the
  label with every choice for that part, each drawn on your instrument.
  Click one to use it: the instrument changes at once and the panel stays
  open, so you can play and compare. Click **Done** (or anywhere else) when
  you're finished. Or scroll over a part or its label to step through the
  choices without opening anything.
- **Materials.** The vibrating element, resonator, coupler and radiator also
  show what they are made of, in colour under their name. The panel for one
  of them has **Made of**, with all 31 materials; or scroll over the
  material's name on the label. The resonator, coupler and radiator always
  share one material, so changing it on one changes all three. The vibrating
  element trembles while it sounds (unless Reduce Motion is on).
- **Hover over anything** (a part, a label, a material name, a control, a
  choice in the panel), or move to it with **Tab**, and the panel at the
  bottom says what it does, and (for a material) how stiff and heavy it is
  and how long it rings. The green line tells you how your combination will
  play, and the little screen shows the sound's waveform as you play. The
  part you're looking at is drawn a little heavier, and its label lights up.
- **The controls under the buttons** (Force, Size, Brightness, Decay,
  Position, Resonator and Age, described [below](#the-controls)) shape how
  it plays. Drag one to change it (hold **Shift** for small steps), scroll
  over it, or double-click it to put it back to normal. Hover
  over one and the panel explains what it does. Where a row is short of
  room, each control's value moves to the end of its slider so that its
  name is never cut short.
- **More** (at the end of the controls) opens a second row with the four controls you
  usually set once: Play Mode (a switch: click Poly or Mono), Glide Time,
  Fine Tune and Output. Click **Less** to tuck them away again.
- **Presets** has 19 ready-made instruments to start from. **Surprise Me**
  picks every part at random. Both replace your whole instrument, so each
  leaves an undo point first: REAPER's **Edit → Undo** puts back the
  instrument you had. **Play C4** plays a note so you can hear a change
  without touching your keyboard.
- **Lock** keeps a part when you press Surprise Me. Click the part, then
  **Lock**: the part and what it's made of stay, and its label shows a small
  padlock. Click **Locked** to let it go, or choose **Options → Unlock Every
  Part**. The bell, body and coupler share one material, so locking any of them
  keeps it. Presets still replace every part, locked or not.
- **Options** sets the **Interface Size** (100%, 125%, 150% or 200%: every
  word, control and line grows together) and **Reduce Motion** (the
  instrument stays still while you play; the little waveform screen still
  shows the sound, because that is the sound itself). Both are saved with
  your project. A large size needs a large window: if the window is too small
  for it, everything is drawn as large as the window allows (never smaller
  than 100%), and the Options menu says what size it is shown at. Make the
  window bigger by dragging its corner and the size you chose comes back.

- **Options → Theme**: the window in any of Kalibre's twenty colour themes:
  Midnight Yellow (as it always was), Violet Lime, Crimson Night, Obsidian,
  Silver Lagoon, Cobalt Flare, Emerald Glow, Ember Gold, Frostbite, Copper
  Tide, Plum Gold, Pebble Lemon, Graphite Tangerine, Gunmetal Blue, Slate
  Mint, Ink Azure, Chalk Apricot, Concrete Green, Steel Turquoise and Linen
  Meadow. Silver Lagoon, Pebble Lemon, Chalk Apricot, Concrete Green and Linen
  Meadow are the light ones.
- What a click changes in the window passes from how it was to how it is,
  instead of jumping. **Fades** in the same menu turns them off.

### Using it from the keyboard

Click the window first, so it has the keyboard.

| Key | What it does |
|---|---|
| **Tab** / **Shift+Tab** | Move to the next or previous button, control or part's label. A white ring shows where you are, and the close-up panel shows what it is. The order is the buttons, the controls, then the parts in the order the energy flows. |
| **Return** or **Space** | Press the button; open a part's panel of choices; switch Play Mode. In the panel: use the choice the ring is on. |
| **←** **→** **↑** **↓** | Step a part through its choices; move a control (hold **Shift** for small steps); switch Play Mode. In the panel: move between the choices. |
| **Delete** (or **Backspace**) | Put a control back to normal. |
| **Esc** | Close the panel of choices (the ring goes back to the part's label); press again to let go of the keyboard focus. |

While the panel of choices is open, Tab moves only through it (Done, the
choices and Made of), and a click outside it just closes it.

REAPER may keep some keys for itself (Space often starts playback). If a key
does nothing here, either use **Return**, or turn on REAPER's *Send all
keyboard input to plug-in* in the FX window's menu. Your playing keyboard and
MIDI are not affected either way.

Earlier versions showed 3D renders of every part. They are set aside for
now: the models are still in the [`blender`](blender/README.md) folder, one
Blender file per part, if you'd like to open them in Blender.

## The parts

### Energy source: where the power comes from

| Option | What it does |
|---|---|
| **Breath** | A steady stream of air. Notes last as long as you hold the key. |
| **Bow** | A bow drawn at steady speed. Sustains, with a little rosin grit. |
| **Finger** | One soft push. Each note is played once, gently. |
| **Plectrum** | One sharp flick. Bright and quick. |
| **Hammer** | One hard blow. Very sensitive to how hard you play. |
| **Electricity** | A steady, perfectly smooth drive. Sustains forever. |

A *steady* source (breath, bow, electricity) with a *striking* exciter keeps
striking while you hold the key: a drum roll, a mandolin tremolo, a buzzer.
A *single push* (finger, plectrum, hammer) into a *sustaining* exciter (reed,
lips, bow) makes each note swell and then fade, like squeezing a bulb.

### Exciter: what actually touches the vibrating part

| Option | What it does | Sustains? |
|---|---|---|
| **Reed** | A cane reed chopping the airflow into pulses (clarinet) | yes |
| **Lips** | Buzzing lips, a valve that blows open (trumpet), Trombolese's lip model | yes |
| **Hammer** | A hard, short strike (piano) | no |
| **Bow** | Stick-slip friction (violin) | yes |
| **Plectrum** | Pulls it aside and lets go (guitar) | no |
| **Mallet** | A soft, padded strike (marimba) | no |

### Vibrating element: the part whose vibration sets the pitch

| Option | What it sounds like |
|---|---|
| **String** | A stretched string. Stiff materials have to be thick rods, so a marble or glass "string" rings like a bell. |
| **Membrane** | A drum skin: inharmonic, rings near the edge, thuds in the middle. |
| **Bar** | A xylophone-style bar: overtones at 2.76 and 5.40 times the note. |
| **Plate** | A flat sheet, like a gong or bell plate: dense and shimmering. |
| **Reed** | A clamped tongue or tine, like a kalimba or harmonica. Blown, it buzzes. |
| **Air Column** | Air in a tube, like a clarinet, trumpet or flute. |

### Materials: for the element, and for the resonator

31 materials. Each is described by its real stiffness, density and internal
loss, which decide how long it rings and how bright it stays.

| Family | Materials |
|---|---|
| Metals | Steel, Brass, Bronze, Aluminium, Gold, Tin (galvanised roof sheet), Car Panel (painted steel), Chain Link (steel wire mesh), Handpan Steel, Foil (crumpled aluminium) |
| Glass and stone | Glass, Crystal, Ice, Marble, Clay |
| Woods | Wood (plain hardwood), Spruce, Rosewood, Bamboo |
| Plastics | Plastic, PVC, Nylon, Carbon Fibre, Cling Film |
| Soft and natural | Bone, Gut, Leather, Rubber, Paper, Cardboard, Jelly |

Ice, marble, clay, wood, bone, foil, tin and chain link are irregular
inside (bubbles, cracks, grain, creases, ribs), which splits each resonance
into a slowly beating pair. Some materials also misbehave the way the real
things do when you play them hard: **tin and chain link rattle**, a **car
panel clanks**, **cling film slaps and buzzes** like a kazoo, and **foil
crackles**. Play softly and they stay clean. Rubber, paper, cardboard,
leather and jelly are very soft and lossy: they thud, and jelly wobbles in
pitch.

**Every Reverberator option is here.** Reverberator's options are objects;
these are the materials they are made of:

| Reverberator | Instrument Creator material |
|---|---|
| Chain Link Fence | Chain Link |
| Ice Sheet | Ice |
| Tension Wire, Piano String, Guitar String, Metal Barrel | Steel |
| Gong | Bronze |
| PVC Pipe | PVC |
| Glass, Wine Bottle | Glass |
| Marble | Marble |
| Car Body Panel | Car Panel |
| Leather | Leather |
| Violin String | Gut (or Steel) |
| Steel Handpan | Handpan Steel |
| Toilet Roll Tube | Cardboard |
| Aluminium Foil | Foil |
| Cling Film | Cling Film |
| Corrugated Tin Roof | Tin |

To make, say, a PVC flute, choose **Air Column** with **PVC** as the element
material (and PVC for the resonator too, if you like).

### Resonator: what the vibration fills

| Option | What it does |
|---|---|
| **Bore** | A cone-shaped tube tuned to each note: reinforces every harmonic (saxophone). |
| **Soundbox** | A hollow body with a guitar's resonances, moved by its material and the Size control. |
| **Pipe** | A stopped tube under each note, like a marimba's: reinforces the odd harmonics. |
| **Cavity** | A pocket of air (gourd, bottle): a hollow boom, with the walls ringing. |
| **Body** | A solid block of the material, which adds its own ring. |

### Coupler: how the vibration gets from the element to the resonator

| Option | What it does |
|---|---|
| **Bridge** | The bright "bridge hill" of a violin or guitar, around 2.5 kHz. |
| **Soundpost** | Strong coupling into the body: warm and woody, with a shorter ring. |
| **Mouthpiece** | A small cup: a vocal, brassy formant. |
| **Windway** | A narrow air duct (recorder): breathy. It turns lips or a bow into a flute's air jet. |

### Radiator: how it gets into the air

| Option | What it does |
|---|---|
| **Bell** | Throws the highs forward, and gets brassy when played loud. |
| **Soundboard** | A wide board that spreads and softens the sound. |
| **Drumhead** | A skin that rings along, like a banjo head: twangy, with a low boom. |
| **Cone** | A loudspeaker: electric-instrument tone with a little amplifier grit. |

### The controls: how it is played

| Part | Option | What it does |
|---|---|---|
| **Frequency Control** | Fret | Fixed semitone stops; in Mono mode new notes hammer on. |
| | Tone Hole | Harmonics above about 1.5 kHz leak out (woodwind); in Mono mode, a key blip between notes. |
| | Valve | A few notes are slightly sharp, as on a real trumpet; in Mono mode, a valve blip between notes. |
| | Slide | Every note glides from the last one (trombone). Pitch bend covers 7 semitones. |
| | Key | Every note is independent (piano). |
| **Tuning Mechanism** | Peg | Never quite in tune, drifting a little. |
| | Tuning Pin | Piano-style stretched octaves. |
| | Machine Head | Exact equal temperament. |
| | Slide | Each note starts a little flat and settles into tune. |
| **Damping** | Damper | Stops the note when you let go (sustain pedal lifts it). |
| | Mute | Darker and more nasal. |
| | Palm | Short, chunky notes. |
| | Felt | Soft, dark, intimate; strikes are softer too. |
| | Hand | Darker and slightly flat, like a hand in a horn's bell. |
| **Modulation / control** | Keywork | Mod wheel blows or bows harder. |
| | Pedals | Sustain (CC64) and soft (CC67) pedals; mod wheel lifts the dampers. |
| | Valves | Mod wheel half-presses a valve: pitch sags, tone gets stuffy. |
| | Levers | Mod wheel bends notes up by as much as a whole tone. |
| | Electronics | Mod wheel adds vibrato and tremolo. |

## The controls

| Control | What it does |
|---|---|
| **Force / Pressure** | How hard it is blown, bowed or struck. |
| **Size** | Scales the resonator, coupler and radiator: bigger is lower and boomier. |
| **Brightness** | Lets the high frequencies ring longer (+) or die faster (−). |
| **Decay** | Longer or shorter ring, without changing anything else. |
| **Excite Position** | Where the exciter touches: near the end (thin, bright) or towards the middle (full, round). |
| **Resonator Amount** | How much of the resonator you hear against the bare element. |
| **Play Mode** | Poly, or Mono (Legato): one note at a time, so frets, tone holes, valves and slides change pitch the way they do on the real thing. |
| **Glide Time** | How long a Slide takes to reach the next note. |
| **Fine Tune** | ± 100 cents. |
| **Output** | Overall level. |
| **Age / Rust** | How old and neglected the instrument is, from new (0%) to found in a skip (100%). See below. |

### Age / Rust

Turn it up and the whole instrument wears out, whatever it is made of:

- **it rings for less time and sounds duller**: rust, cracks and tired joints
  add internal loss, most of all to the high frequencies, and the resonator
  goes dead too. At 100 % a marble marimba note fades in less than half the
  time;
- **it goes uneven**: rust patches and cracks split every resonance into a
  slowly beating pair, even in materials that were clean;
- **it goes out of tune**: every note is off by its own amount (up to about
  a quarter of a semitone) and wanders slowly;
- **things come loose**: everything starts to rattle when played hard, and
  gets a little rusty grit;
- **it leaks**: blown and bowed instruments get wheezy and breathy, and old
  tubes are rougher inside.

The drawing rusts to match: the parts made of a material turn rust-coloured
as you turn Age up (metals most). Struck,
plucked and bowed instruments get a little volume back as they age, so an
old one is only a few dB quieter than a new one. Presets don't change the
Age control, so you can make any preset old. Changes to Age apply to the next
note you play; the tuning wander and the leaks act on notes already playing.

Everything you can change is in the window, so REAPER's own list of
sliders is hidden (it would otherwise sit above the window and squash it).
Every part choice and every control can still be automated: in REAPER, use
the track's envelope button or the **Param** menu at the top of the FX
window.

## MIDI

Velocity, pitch bend, mod wheel (CC1), breath controller (CC2), expression
(CC11), channel pressure (aftertouch), sustain pedal (CC64) and soft pedal
(CC67) all do something. Up to 8 notes sound at once.

## Presets

| Preset | Recipe |
|---|---|
| Bamboo Saxophone | breath, reed, bamboo air column, bore, mouthpiece, bell |
| Ice Violin | bow on an ice string, ice soundbox, bridge, soundboard |
| Marble Marimba | mallet on marble bars over marble pipes |
| Glass Trumpet | lips on a glass air column, mouthpiece, bell, valves |
| Crystal Music Box | plucked crystal tines on a crystal block |
| Rubber Tuba | lips on a big rubber bore |
| Electric Bone Harp | plucked bone strings in a bone cavity, through a speaker cone |
| Clay Drum | mallet on a clay membrane over a clay cavity, palm-damped |
| Jelly Gong | a rolled jelly plate |
| Steel Flute | an air jet across a steel air column (windway) |
| Bowed Ice Bar | a bowed ice bar over an ice pipe |
| Golden Piano | hammered gold strings in a spruce soundbox |
| Paper Accordion | breath through paper reeds |
| Carbon Trombone | lips, carbon-fibre bore, slide, mono |
| Buzzing Glockenspiel | an electric buzzer hammering aluminium bars |
| Bronze Bell Plate | a hammered bronze plate |
| Plastic Recorder | an air jet in a plastic tube over a plastic pipe |
| Cling Film Kazoo | lips buzzing a cling-film membrane over a cardboard cavity |
| Tin Roof Banjo | plucked steel strings, a tin cavity and a drumhead |

## Tips

- Sustaining instruments (reed, lips, bow, jet) respond to how hard you play,
  to the mod wheel with *Keywork*, and to a breath controller if you have one.
- For a real legato wind or brass line, set **Play Mode** to *Mono*.
- Very lossy materials (rubber, paper, cardboard, leather, jelly) are quiet and short when struck.
  That's what they are like; give them a steady energy source, or turn Decay up.
- Changing a part changes the next note you play. Notes already sounding
  finish as they started.

## How it works, briefly

- **Strings and air columns** are *waveguides*: a delay loop the length of one
  round trip, with the material's losses and stiffness built into the loop,
  tuned so each note lands exactly on pitch (Reverberator's method). Air
  columns lose energy the way Trombolese's bore does, to the thin layer of air
  rubbing on the wall, and at the open end.
- **Membranes, bars, plates and tines** are *modal*: a bank of resonances at
  the shape's textbook frequencies, each decaying at the rate the material's
  loss factor gives it. When a bow, reed or lips drive one, each resonance
  becomes its own small loop ("banded waveguides"), so the exciter can grip it.
- **Exciters** are the standard physical models: a clarinet reed, Trombolese's
  lip valve (a mass on a spring that blows open, with the airflow through it
  solved exactly), a bow's stick-slip friction, a flute's air jet, and shaped
  strikes whose hardness depends on how hard you play and on the material.
- **Couplers, resonators and radiators** shape and spread the sound after the
  element: tuned tubes for bore and pipe, measured body resonances for the
  soundbox, a Helmholtz resonator for the cavity, the material's own plate
  modes for a solid body.
- All combinations are level-matched, so switching parts doesn't jump in
  volume.

Further reading:

- [`docs/PARTS-AND-MATERIALS.md`](docs/PARTS-AND-MATERIALS.md): the
  technical reference: every part and material, with the equations, the
  constants and the measurements behind them.
- [`docs/adr/`](docs/adr/README.md): the big design decisions and why they
  were made.
- [`docs/SESSION-LOG.md`](docs/SESSION-LOG.md): how it was built and
  measured, including what went wrong, and what is still open.

## Relation to Trombolese and Reverberator

- From **Trombolese**: the lip valve (outward-striking, Bernoulli flow solved
  exactly against the bore), the air column's boundary-layer loss and its
  0.6133 × radius end correction, the lesson that a physical model is only
  right once it is measured, and the practice of measuring the exciter's pull
  on the pitch and taking it out.
- From **Reverberator**: the material table idea (every material as real
  constants), loss factor → decay time, stiff-string inharmonicity,
  phase-exact loop tuning, the dispersion budget, loss filters fitted so the
  loop can never gain energy, and the headless test rig.

## For developers

`tools/` holds a headless test rig built on
[ysfx](https://github.com/JoepVanlier/ysfx), which runs JSFX with the same
EEL2 engine as REAPER, including the graphics:

```bash
tools/build_host.sh                      # builds tools/build/render, shot, inspect, click, hig (~1 min)
python3 tools/sweep.py 60                # every energy x exciter x element: level, pitch
python3 tools/range.py 1=0 2=0 3=5       # one combination across the keyboard
python3 tools/check.py                   # stability sweep, must report 0 failures (~2 min on 8 cores)
python3 tools/play_check.py              # chords, pedal, Mono, Play C4: must pass (seconds)
python3 tools/trims.py                   # loudness trims after a sound change
python3 tools/shot.py out.png            # screenshot of the window
python3 tools/render_parts.py            # the 3D renders (set aside, ADR 0024; ~40 min)
python3 tools/render_parts.py --blend    # save the models as .blend files in blender/
tools/build/click Instrument-Creator.jsfx - 940 720 55,83,0 55,83,1 30,83,1 30,83,0   # drag a control
python3 tools/hig_check.py               # the window against Apple's guidelines (under a minute)
python3 tools/spectrograms.py out.png    # spectrograms of every preset
```

On the `plugin` branch, the plugins are built by `plugin/build.sh` (on a Mac for the real thing; it
also compiles on Linux as a check) and by `.github/workflows/plugin.yml` on
every push, which also runs pluginval and clap-validator on them. Pushing a
tag such as `v1.0` publishes the zip as a release.

The Python tools need `numpy`, `scipy` and `matplotlib`; the 3D renderer
(set aside) needs Blender's Python module (`pip install bpy`) and `Pillow`.
See `CLAUDE.md` for the traps.

## Licence

GPL-3.0, see `LICENSE`.
