# Sound

Each scene can have a sound file, `sounds/scenes/<scene>.json`. `tools/build_sound.py` turns it and the samples it names into two files in `max/`, and `psx.sound.js` plays them from where the camera is.

```
python tools/build_sound.py              every scene that has a sound file
python tools/build_sound.py one-bell     just that one, in about a second
```

Then click **reload** in the patch. The scene's geometry is not touched. `build_scene.py` and `build_overworld.py` do this too.

Every scene has a sound file: the nine demos, all the templates and the overworld. A scene you make yourself is silent until you write one.

## In the patch

Sound comes on with the patch. **M** mutes. `report` prints what every sound is doing, and the line under it shows what you are hearing now, or "silence". `solo bell` leaves one sound, `solo` brings the others back.

## A sound file

```json
{
  "room": {"kind": "room", "level": 0.6},
  "steps": {"kind": "wood", "gain": 0.2},
  "silence": [5, 12],
  "emitters": [
    {"name": "bell", "sound": "bell-great", "item": 21, "when": "still > 7", "again": [50, 110], "near": 2, "far": 26}
  ]
}
```

| Key | Meaning |
|---|---|
| `room` | `kind`: `none`, `closet`, `room`, `hall`, `church`, `cavern`, `pipe`, `valley`. Or your own `size` (0 to 1), `wall` (0 to 0.92, how much each echo keeps), `damp` (hertz), `level` |
| `fluid` | loudness of the moving fluid's own sounds, if the scene has any: see [fluid.md](fluid.md) |
| `steps` | your footsteps: `stone`, `wood`, `carpet`, `snow`, `grass`, `road`, `metal`, `water`, `sand`, with `gain` and `room` |
| `silence` | seconds that nothing marked `alone` may start after another such sound has ended |
| `level` | loudness of the whole scene |

### What it plays

| Key | Meaning |
|---|---|
| `sound` | a file in `sounds/` without its ending, or `tone`, `wind` or `buzz`, which Max makes as it goes. A list picks a different one each time, or goes in order with `"order": "turns"` |
| `gain`, `pitch` (semitones), `muffle` (0 to 1), `room` (how much echo) | numbers or formulas |
| `freq`, `color` | pitch in hertz and brightness, for `tone`, `wind` and `buzz` |
| `vary` | up to this many semitones off, at random, each time |

### Where it is

With none of these it is all round you.

| Key | Meaning |
|---|---|
| `pos` | `[x, y, z]`, numbers or formulas |
| `item` | the number of an object in the scene, plus an `offset` |
| `"on": "mover"` | the scene's moving object |
| `places` | a list of positions. A loop comes from the nearest, a single sound from any of them |
| `around`, `height` | somewhere new each time, this far from you: `[7, 11]` |
| `repeat` | `[0, 0, 30]`: there is another one every 30 units |
| `near`, `far` | full loudness up to here, silent from here |
| `walls` | `false`: heard through walls. Otherwise they dull it |
| `doppler` | 1 is natural, 0 is off, more is stranger |

### When it plays

Loops and made sounds play all the time unless one of these says otherwise.

| Key | Meaning |
|---|---|
| `every` | seconds between starts, or `[least, most]`. `first` sets the first wait |
| `breathe` | `[fade in, stay, fade out, away]` in seconds, each a number or `[least, most]` |
| `when` | a formula. A single sound plays when it becomes true, a loop is there while it is true (`ease`: seconds to come and go), and with `every` it only counts while true |
| `again` | with `when`: play again after this long if it is still true. `"once": true` = once a visit |
| `after`, `delay`, `chance` | answer another sound, this much later, this often (0 to 1) |
| `notes` | semitones played in turn, one each `every`. `null` is a rest |
| `alone` | waits its turn: never over another `alone` sound, nor in the `silence` after it |

## Formulas

Anywhere above that takes a formula, write it in quotes: `"0.5*smooth(5, -8, z)"`.

| Word | Value |
|---|---|
| `t`, `now` | seconds in the scene; the picture's own clock, which stops with `speed 0` |
| `x y z`, `speed`, `still`, `moved`, `steps`, `air` | you: position, speed, seconds since you moved, distance walked, footsteps, 1 in a jump |
| `dist`, `facing` | how far this sound is, and 1 when you look straight at it, -1 when it is behind you |
| `mx my mz`, `mdist`, `mspeed` | the moving object: position, distance from you, speed |
| `plays`, `since`, `quiet` | times this has played, seconds since it began, seconds since any single sound was heard |
| `visits`, `hour`, `r` | times you have come here since opening the patch, time of day (21.5 is half past nine), a number from 0 to 1 that this sound keeps |

`+ - * / %`, `< > <= >= == !=`, `&& || !`, `a ? b : c`, and `sin cos abs sqrt exp floor min max pow clamp(x, low, high) smooth(from, to, x) noise(x) pulse(x, share) random()`.

Any other word is a cue from outside, 0 until something sends it: `cue storm 0.8`.

A few from the test scenes:

| Formula | Effect |
|---|---|
| `"when": "facing < 0.15"` | music that stops when you look at her |
| `"when": "still > 0.8 && still < 2 && moved > 30"` | one more footstep than you took |
| `"gain": "facing > 0.94 ? 0 : 0.34"` | a clock that stops while you watch it |

## When the texture scrambles

`scramble` cuts the texture page into cells and reads a share of them from the wrong place. The sound does the same with its own memory. The scene's samples sit end to end in one bank, which is cut into blocks, and the same share of them is read from elsewhere, so a bell can have a piece of footstep in it. Both follow the same controls:

| Picture | Sound |
|---|---|
| `scramble` 0 to 1 | the share of blocks that are wrong |
| `scramble_cells` 4, 16, 64 | blocks of half a second, an eighth, or crumbs |
| `scramble_seed`, `step`, `tempo` | a new arrangement: with `tempo` the sound breaks on the beat |
| `scramble_shift`, `drift` | slides where the wrong blocks are read from |

`tone`, `wind` and `buzz` have no memory to mix up. They jump by fifths instead, in a pattern of sixteen that repeats until the next `step`.
The **X** key does it for a moment, or for as long as you hold it.
`memory-palace` and `coral-sea` have a little of it all the time. `glitch 0` keeps the sound whole while the picture scrambles, and values between 0 and 1 give less of it.

## From other Max patches

`[s psxsound]` takes `play bell`, `stop bell`, `set bell gain 0.5`, `set bell when "still > 3"`, `unset bell`, `cue storm 0.8`, `mute 1`, `glitch 0`, `level 0.5`, `reverb 0.5`, `solo bell`, `reload`.

`[r psxsoundout]` gives `scene one-bell`, `start bell`, `stop bell`, so a sound can set off your own synths, lights or MIDI.

## Doodles

Touched doodles are heard through the same 24 voices: see [doodle.md](doodle.md#sound). `solo` and `report` know them by name.

## Your own recordings

Put a WAV in `sounds/` and use its name. (AIFF, FLAC, MP3 and OGG work if ffmpeg is installed.) A name ending in `-loop` repeats, and the seam is hidden for you. They are made mono, 22,050 Hz, and given the PlayStation's 4-bit grain. Say who made it in `sounds/<name>.txt`: that line appears in the scene's credits. Everything in `sounds/generated.txt` was computed by `tools/make_sounds.py` and is credited as AI-generated.

## How it works

24 voices, as on the console, in `psx_voice.maxpat`; when more are wanted, the loudest win. Each is one `gen~` (`psx_voicedsp.gendsp`) that plays from the scene's bank or makes its sound, then places it: the far ear hears it later, softer and duller. They share one reverb (`psx_roomdsp.gendsp`), laid out like the PlayStation's. The room fades more slowly with distance than the sound itself, so far things are mostly echo.
