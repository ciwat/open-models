# Doodles: from a line to a moving thing

Draw an outline and it swells into a low-poly solid with bones in it, hangs itself on what you drew before, moves, and has attributes. Creatures, vegetation, machines, buildings, instruments and arithmetic fractals, and any mixture: a house with legs walks.

Draw at leisure in `max/psx_doodle.maxpat`, or run `python tools/build_doodle.py` for a page that runs the same script in a browser.

![A walking homestead, a sunflower, a strider and a walking Sierpinski triangle, a town on legs behind the castle, and a creature being drawn in the air](doodles.png)

## In the overworld, and every scene

| Key | While walking |
|---|---|
| G | call the next one to you |
| R | ride the nearest, and get down again |
| H | send the nearest home |
| K | the nearest stays here, or comes along |
| [ and ] | the nearest gets smaller, bigger |
| T | touch it and hear it: strings, keys and doors move too |
| C, or right-click | the credits: what it is, who drew it, what it is made of |
| P | draw in the air: drag to draw, comma and full stop change the part (with shift: the family), I the ink, F the shape, G the growth (with shift: back), V turns it to be drawn from the side, front or top, Z undoes, P brings it to life. A card in the corner shows them all. It is kept in your list |
| J | whether they speak with each other of their own accord |
| L | the list of your own: comma and full stop choose, Enter calls, Backspace twice forgets, L closes |

The DOODLES section of the patch, far right near the bottom, has the same as buttons, and menus for part, form, growth and ink. What walks follows you, also through gates. What can't walk is planted where it was called, and is still there when you return in the same session. A doodle with a light in it lights the scene (it borrows the last of the scene's four lamps). Six may be out in a scene. There are 57 ready-made ones; pick one by name in the `call one` menu, or press G to go through them. The list and its order is `called` in `anatomy.json`, and `tools/make_doodles.py` holds the lines most of them are drawn from; ones you save join them until the patch is closed. `savefile <name>` saves the nearest.

![Drawing in the air: the card shows part, ink, side, shape and growth](doodle-easel.png)

## Your own, kept

![The list of your own doodles, with one chosen](doodle-list.png)

Everything you bring to life with **P** is kept in `my_doodles.json` beside the patch, on your computer only: Git ignores it. It is named after its ink and its family (`teal_creature`) and dated. **L** lists them in any later session, and so does a menu in the DOODLES section and in `psx_doodle.maxpat`, where one can be changed.

- `rename old faithful` names the one chosen in the list, or else the nearest. `[` and `]` change the size that is kept.
- `my_doodles_backup.json` is the list as it was before the last change, and is used if the first is damaged. Copy both to move them.
- `savefile` writes the nearest to a file of its own, `doodle_<name>.json`, to share it.
- The browser page opens the list too: **Open a file**.

## Riding

![Getting on a homestead, riding it, the view from its roof, flying over the woods on the beast, and a town before and after setting off](doodle-riding.png)

Stand near one and press **R**. The view glides from your own eyes to behind and above it, as far back as its size asks for, and widens as you speed up. Press **R** again to get down.

| Key | While riding |
|---|---|
| W, S | go, back up |
| A, D | turn it |
| Shift | hurry |
| Space | hop. With wings or a rotor: hold to climb, let go to glide down |
| Drag | look round. Once under way the view swings back behind |
| Wheel | nearer, further |
| Tab | from behind, or in the saddle |

You sit on the first part drawn, or on whatever lies still on top of it. Big ones are faster but slower to turn, and you feel their steps. Gates take you through together, if it fits the next scene. What can't walk can be climbed for the view; what is under 1.2 m is too small.

## Side, front, top

![The same creature on the easel, from the front and from above](doodle-views.png)

`from side`, `from front` or `from top` (**V**) turns what you have, and the next line is drawn from there. From the front it looks at you; from above it faces right. The dashed line is its middle.

- A line hangs on the part you see under it. Mostly over that part, it sits on its skin, like an eye; mostly beyond, it goes through its middle, like a tail or a wing.
- Pairs are mirrored across the dashed line. Draw across it and you get one, since it has both sides already.
- Rotors, propellers, saws and sails turn about the way you looked at them.
- Good from the front: faces, ears, antlers, propellers. From above: wings, tails, fins, rotors. Draw legs from the side, where front and back ones differ.

### Three quarters

![A creature drawn on from three quarters, and seen from the side, the front and above](doodle-quarter.png)

`from quarter` (**V** once more, when there is something to add to) looks at it from half in front and a little above. The dashed line runs over the body, where left meets right. One line cannot say how deep it goes, so the part you draw decides:

- Mostly over a part, it sits on the skin you see: eyes on the corner of a head, windows round a tower.
- A limb with a twin (arm, leg, wing, ear, tentacle, stilt) starts on the skin where you began it and reaches out, clear of its twin. Drawn towards the front it is longer than it looks, as things are that come towards you. Legs stand rather than reach.
- Everything else, such as a tail, a neck, a horn or a second head, lies in the middle, where the dashed line is.

From the side it lands exactly where that says, so turn it (**V**) to check, and **Z** if it guessed wrong (**Y** or **shift Z** brings the line back, until you draw another). Bodies are better drawn from the side.

### One or a pair

**T** on the easel (`pair 1`, `pair 0`) switches between a pair and a single one, for the part you draw with now; the next part has its own habit again. A single one mostly over the body sits on the side you see, one that sticks out from the side view goes in the middle. From three quarters a single limb stays on the side you began it, unless that is near the middle.

Each part keeps its side in the file as `"view"`; without it, it was drawn from the side.

## Size

`metres 11` is how tall it is, from 0.1 to 60. Size counts: big things step slowly, over what small ones walk round; they carry, reach and shelter more, glide and dodge less.

## Talking

![An ox and a hare, before and during a conversation](doodle-talking.png)

Doodles with a head or a sense organ (anything that gives `sense`: eyes, ears, antennas, lamps, windows, towers) hear a call within reach, turn to it and may answer. `sense` is how far they hear, the caller's `voice` and both sizes how far it carries. The rest can be heard, but do not take part. **T** starts a conversation; every so often they start one themselves, unless **J** (`talk 0`) stops that.

| The answer | When | What is sung |
|---|---|---|
| an echo | loyal ones, and friends | what was heard, in its own scale and voice. One note is off until they know each other |
| a question | curious ones | the last two notes, then up |
| an answer | calm ones | what was heard, turned upside down, and home |
| in its own words | otherwise | a variation of its own tune |
| a goodbye | at the end | three notes, down to home |

Every kind of part is a layer of the sound. A reply always has the leading one, usually the throat; which others join is drawn by lot. The lot is seeded by the drawing, so it is a habit and not a whim, and weighted twice: by the reply (an echo is nearly always the throat alone, a question takes bright layers such as eyes, ears and bells, an answer heavy ones such as legs and walls, a goodbye airy ones such as wings and tails, its own words most of them) and by the attributes (attack and guard for heavy, glide and agility for airy, magic, charm and sense for bright). The odds are `MIXES` in `psx.doodle.js`. Its own calls (**T**) do the same: the theme has every layer, each of the three variations only some. A card on the screen says which, and how well it knows you.

![The card after T: friendship, and the layers you hear](doodle-card.png)

A conversation has 3 to 5 calls, and others within reach may join in. Each exchange makes two of them closer; friends answer sooner and echo more, and one who echoes keeps three notes of what it heard, which turn up in its second variation. Its theme stays its own. Your own doodles remember: when a conversation ends, their friends (by name) and the phrase they picked up are written to `my_doodles.json`. Ready-made ones are kept there too, by name.

## Singing with you

![Riding an ox that sings what it is played](doodle-singing.png)

While you ride, play a MIDI keyboard (`notein`, any port) or **1** to **0**, and your mount sings. Size is in the pitch, as it is with **T**: a MIDI note keeps its name but goes to the octave of the doodle, so that middle C is the C nearest to where its own tune lies (`register 0` leaves notes in the octave you play). The ten keys are spread evenly over one, two or three octaves round that place (**-** and **+**), so most lie between the notes of a piano. They have no velocity: they are as loud as you are fast. The cauldron does not get the numbers while you ride.

How well it follows is `friendship x (0.8 + 0.4 x loyalty)`, 1 at most:

| From | It | Pitch | Loudness |
|---|---|---|---|
| 0 | goes its own way | its own tune, up to two steps nearer to you | its own |
| 0.3 | listens to you | the nearest note of its scale, late, sometimes the one beside it | partly yours |
| 0.6 | sings with you | the nearest note of its scale, at once | mostly yours |
| 0.85 | sings as you play | your note, whatever it is, in its octave. The least loyal (under 13 of 99) never quite get there | yours |

The harder you play, the more of it sounds. Two of its other layers can join the leading one, drawn by lot in the same way, each from a velocity of its own: the fierce are quick to stamp, the calm hold back. It takes friendship too: none below 0.3, one below 0.6, then both. On the number keys, riding faster is playing harder. The card names those that joined.

**U** hides the cards for singing, friendship and drawing, and brings them back; it is remembered in `my_screen.json`, with the shape of the picture. Your list (**L**) and the credits (**C**) still come when you ask.

Friendship grows with the way you go together (riding three times as fast as walking), with each note you play and with **T**, now and then; always by a share of what is missing, so it slows down. The loyal are quicker. It is kept in `my_doodles.json`: with each doodle of your own, and under `ready_made`, by name, for the others, along with their friends among each other. `befriend 0.7` sets it for the nearest, to try the stages.

A call is a finished recording and cannot follow you, so when you get on it practises four notes, an octave apart. Voices, reeds and pipes go round in whole periods for as long as you hold, struck and plucked things ring out. The nearest of the four is bent to the pitch it chose. `psx.sound.js` has `sung`, `singing` and `unsung` for it, and the voice in `gen~` a `v_back`.

## Scramble

![An octopus, a cottage, a sunflower and a crab: before, just hit, and while they heal](doodle-scramble.png)

**X** scrambles the textures of a scene, and doodles with it, each as its attributes let it:

| Attribute | Does | Comes from |
|---|---|---|
| `scramble_resistance` | how little gets through: 0 lets in all of it, 50 about half, 99 almost nothing | carapaces, walls, hulls, domes, trunks, eyes and antennas; ink of the guard kind; size |
| `scramble_heal` | how soon it is whole again: from 40 seconds for a full scramble down to under one | leaves, flowers, fruit, tentacles, bells and fractals; ink of the magic kind; being small |

Every new arrangement (X, `step`, a beat of `tempo`) hits again, and between them they heal, even where the scene stays scrambled. **X** works while you ride and play, too: the note that sounds comes apart as much as the skin of the one that sings it, and heals with it; hold X and it is rearranged about three times a second. A torn block is another moment of the same note, as it was, an octave off or a fifth up, so it is out of joint but not out of tune. What is struck or plucked keeps its strike, then stutters. This happens in the voice itself (`v_torn` in `gen~`), without a break in the note. Touch one while it is scrambled and its sound comes apart in the same share: blocks of its samples are read from elsewhere, as `psx.sound.js` does to the scene. The rider is scrambled with the mount. The browser page has **Scramble it** (X); `psx_doodle.maxpat` has `burst 1`.

The share travels with each doodle in its texture coordinates: `psx.material.jxs` with `own` at 1 reads whole numbers added to u as 64ths.

## Sound

Press **T** beside one, or **Touch it** in the browser page. Every doodle has a sound and a melody of its own, computed from what it is. The first touch is its theme, the next three vary it, and then the theme returns. In a scene it comes from where the doodle stands, with the echo of the place.

| What | Does |
|---|---|
| size | the pitch (4 m is about a fifth lower than 2 m), the pace, how far it carries |
| kind of a part | what it sounds like: its `sound` in `anatomy.json` |
| its length, its area, how many | how high, how loud, how often. Strings, pipes, keys and bells are played one by one, each as high as it is short |
| growth | a tune from the same numbers: Pascal's remainders, the ups and downs of Collatz, common divisors |
| attack, guard, magic, charm, shelter | rougher; duller; echoes; doubled; an inner room |
| hp, agility, glide | longer; quicker, with more calls; breathier |
| hp and voice | how loud. Curiosity makes a call end on a question |

### Melody

| What | Does |
|---|---|
| main ink | the scale (`mode` in `anatomy.json`, in semitones), and the way it varies: attack inks push the rhythm and leave gaps, magic ones add grace notes and leaps, guard ones hold notes and move phrases |
| other inks | where the tune moves from phrase to phrase |
| kinds of parts | the figures it is made of (`melody` in `anatomy.json`): legs march, wings flutter, tails fall, tentacles coil, horns blow a fanfare |
| size | small: up to 11 notes, wide steps, quick. Big: 3 or so, close together, slow |
| curiosity, agility | how far a variation strays. A curious one ends on a question |

An instrument plays the tune on the strings, pipes or keys it has; else the throat sings it; else the largest part that has a pitch. Growths keep the tune of their numbers and start elsewhere in it. Words for `melody`: `hum call rise fall bark march skip flutter wave coil fanfare drone peal`.

Words for `sound`: `voice` (a throat: body, head, neck and jaw share one), struck `wood clack stone metal glass chime bell key drum thud pop blip count`, moving air `swish flap splash rustle rattle hiss puff roar grind`, and `string pipe reed creak squelch motor servo`.

The samples are worked out in `psx.doodle.js` and written to `buffer~ psxcries`; `psx.sound.js` places them.

## Credits

Doodles are a source of their own in the credits, outlined in chalk. `"by": "AI"` in a file says it was ready-made; without it, it was drawn by you, and a ready-made one you add a part to becomes yours. Put your own name there if you like.

## Growth

A part can be repeated by a rule: you draw one piece, `grow <rule> [order 1 to 5]` does the rest. Ink is only spent on what you draw.

| Rule | |
|---|---|
| `sprout` | every tip carries a smaller copy of the whole drawing, so a forked line is its own rule |
| `whorl` | up the stem it hangs on, each a golden angle on |
| `spiral` | packed like the seeds of a sunflower |
| `tuft` | a clump from one root |
| `pascal` | Pascal's triangle without the multiples of `modulo`; 2 gives Sierpinski's triangle. Remainders pick the ink |
| `carpet`, `sponge`, `cantor` | places by their digits in base three |
| `collatz` | every number n carries 2n, and (n - 1) / 3 where that is odd: all ways back to 1 |
| `gcd` | a town whose tower at x, z is as tall as their greatest common divisor |

One doodle has at most 6,000 triangles; a rule that would need more stops early.

## How a line becomes a rig

1. **Outline.** The line is closed, evened out and smoothed; sharp corners stay. If it crosses itself the bigger loop is kept. A line left open becomes a rod.
2. **Skeleton, from Teddy** (Igarashi, Matsuoka and Tanaka, SIGGRAPH 1999). The outline is cut into triangles. One with no edge on the outline is a junction. It is a **hub** if all three ways out lead to something `fork` times as long as half its width.
3. **Ribs.** Every limb between or beyond hubs is crossed by 2 to 9 ribs. The triangles say which place on one side lies opposite which on the other; that pairing is smoothed and read at even steps. Chunky shapes are sliced straight across instead.
4. **Form** makes it solid: ribs swell into ovals (`round`, `tube`, `fin`, `blade`, `shell`, `bowl`), or the outline is cut out flat (`slab`, `block`).
5. **Bones.** Chains part at hubs; along a limb a bone ends every so many ribs. A rib belongs to one bone, so there are no weights.
6. **Kind** gives the motor: `walk`, `flap`, `roll`, `hinge`, `pluck`... A motor is a rule, not a clip, so it fits any proportions.

## Your own anatomy: `max/anatomy.json`

A kind is one line. Add an anatomy by adding a block of them.

| Field | |
|---|---|
| `form` | its usual form; the player can choose another |
| `at` | `centre` = hangs and turns by its middle, else by the end that overlaps |
| `bones` | bones in a chain; 1 = stiff |
| `motor`, `axis`, `amp`, `rate` | `hold breathe pulse wave rattle look swing sway ripple grip flap spin roll pump hinge touch pluck walk` |
| `pair`, `seat`, `splay` | one on each side, how far out (1 = on the surface), degrees leaning outwards |
| `grow`, `order`, `shrink`, `twist` | its own growth rule; the last two are for `sprout` |
| `front`, `leaf`, `glow`, `rooted`, `sunk` | sits on the near side, nothing hangs on it, lit, stays put, may go into the ground |
| `sound` | what it sounds like when touched |
| `gives` | trait: [`count`, `area`, `length` or `volume`, how much] |

`traits` lists the attributes, combat and everyday. A total of 1 scores 50 and it flattens from there; `per: weight` divides by how heavy the thing is, and `size` is the power of its height that it grows by. Ink leans to attack, magic or guard, and `budget` is how much there is. Curiosity, calm and loyalty come from the first line drawn and change with `feel curiosity 5`.

All messages are at the top of `max/psx.doodle.js`.
