# Memory

What you look at in one scene can come back in the textures of the next ones. The longer the middle of the picture rests on something, the likelier it is to return.
`max/psx.memory.js` keeps the memories. It starts empty every time the patch is opened, and existing scenes need no rebuilding.

## When memories show

- **In a scramble** (the X key, `burst`, `tempo`, or a scene that is always a little scrambled): a share of the scrambled cells shows memories instead of the scene's own textures. That share is `memory`, 0.25 unless you change it.
- **In a memory pull** (the **M** key, or `pull 0.6 4`): only memories surface, over a whole scene, then sink again cell by cell. Hold M to keep them up.

Nothing happens in the first scene: there is nothing to remember yet. Fluids and the cauldron's pot never show memories.

## Two kinds

- **Glimpses** are the middle of the picture as you saw it, 64 x 64 pixels. A statue stays a statue.
- **Textures** are the piece of the texture page you were looking at. Wallpaper and brick work well. Scanned models turn into a mosaic of tiny patches, since that is how their textures are stored.

`mix` sets how much of the page is glimpses: 0 is only textures, 1 only glimpses, 0.5 half of each.

## Messages to `v8 psx.memory.js`

| Message | Meaning |
|---|---|
| `memory 0.25` | share of a scramble that is remembered. 0 turns it off |
| `pull 0.6 4` | memory pull: this much of the page, gone after this many seconds |
| `mix 0.5` | textures (0) to glimpses (1) |
| `again 1` | also take glimpses while memories are showing, so they become copies of copies. Off to begin with |
| `keep 0.9` | how much of each memory is left at every new scene. 1 = nothing fades |
| `crowd 0.34` | the most one scene may count for, so the overworld does not fill everything |
| `forget` | empty it |
| `flip 1` | only if glimpses come out upside down on your computer |

`set scramble_cells 8.` makes the pieces larger, so glimpses are easier to recognise.

## How long a trip is

In the overworld, a gate leads through 3 scenes, give or take 2, so 1 to 5. Which it is comes from a number made from everything you remember at the moment you walk in: what you looked at, and for how long.
The same memories give the same number, and a little more looking gives another. Set the middle with `stops 3` and the range with `vary 2`, both to `js psx.overworld.js`; `vary 0` makes every trip the same length.
While there is nothing to remember, a trip is `stops` long.

## In a scene file

```json
"look": { "effects": { "scramble": 0.2, "memory": 0.8, "pull": 0.5, "pull_every": 40, "pull_seconds": 5 } }
```

`memory` replaces the usual share in that scene. `pull` makes memories surface by themselves, every `pull_every` seconds.

## How it works

Ten times a second a ray finds the triangle behind the middle of the picture, and the time goes to that object (or, out of a window, to that part of the sky). After 0.6 seconds, and once the view
is steady, one picture is copied back from the graphics card, and again when you have looked four times as long. The best 64 of each kind are kept. While the screen is dark between
scenes, 64 cells of a second texture page, `psxmemory`, are dealt out by the time spent looking. Memories of the scene you are entering are left out.
