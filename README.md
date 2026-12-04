# Wyvern Chaos

![Wyler flight cycle](docs/wyler_fly.gif)

> **Status: abandoned, unfinished.** A large solo project Dante started in 2021
> and later abandoned. It is **not a game-jam entry**, was **never published**
> (no GameJolt/itch.io page, no release build) and is **not playable online** —
> to run it, open the project in GameMaker (see below).

## How to run

This is a **GameMaker Studio 2.3** project (`Wyvern Chaos_2.yyp`). GameMaker games
can only be compiled with the proprietary GameMaker IDE, so there is no Docker or
CLI build. No playable build was ever published.

- **Open in GameMaker:** install GameMaker (the project was last saved with
  IDE **2.3.6.595**, project format `resourceVersion 1.4`; any GameMaker 2.3.x
  or newer opens it, newer versions will offer to convert it), then
  *File > Open* `Wyvern Chaos_2.yyp` and press **F5** (Run). The only room is `rm_run`.
- **Regenerate the preview images** (only needs [uv](https://docs.astral.sh/uv/)):

  ```sh
  make previews
  # or
  uv run --with pillow tools/make_previews.py
  ```

## About

An unfinished side-scrolling **endless flyer** with pixel art. You play **Wyler**,
a small red wyvern that flies automatically to the right while the world scrolls
faster and faster. Holding the button flaps the wings (rise), releasing it
glides (fall); clicking breathes a fire ball toward the mouse cursor.

What is implemented, as read from the GML:

- **Procedural obstacle generation** (`obj_run_general`): "paths" of safe space
  are generated and tracked over time on `ds_list`/`ds_grid` structures, walls
  and obstacles are spawned around them, and the scroll speed ramps from
  -1.15 to -3.75 px/frame.
- **Nine zones** with their own walls, obstacles and enemies: Fields,
  Orcs Outpost, Medieval City, Caves, Dungeon, Volcano, Desert, Pyramid and
  Desert City (`get_obstacles_info`, `obj_run_general/Create_0.gml`).
- **~40 enemies and hazards** built on parent objects (`obj_entities`,
  `obj_obstacles_dad`): archers, orcs, knights, mamluks, mummies, scorpions,
  slimes, bats, lava golems, fire wizards, catapults, cranes, saws, thorn traps,
  falling stalactites, and more.
- **Dragon state machine** (`obj_dragon_dad` / `obj_dragon_breed` / `obj_wyler`):
  fly (flap/glide), three selectable attacks, damage; screen shake, particles,
  a fake-3D layer-parallax helper and a mobile on-screen joystick object.

Development stopped at the prototype stage: there are no menus, sound or win/lose flow.

### Controls

| Input | Action |
|---|---|
| Hold **left mouse button** or **Space** | Flap wings / rise (release to glide) |
| **Left click** | Use the selected attack (attack 1 shoots a fire ball at the cursor) |
| **Q / W / E** | Select attack 1 / 2 / 3 |
| **O / P** (debug) | Previous / next zone (restarts the room) |
| **G** (debug) | Move the generated paths' target height to the mouse Y |

Taken from `obj_dragon_breed/Step_0.gml`, `obj_dragon_dad/Step_1.gml`,
`obj_wyler/Step_0.gml` and `obj_run_general/Step_0.gml`.

## Screenshots

All sprites (first frame each), generated from `sprites/*/*.png`:

![Sprite contact sheet](docs/sprites_contact_sheet.png)

Every frame of `spr_wyler` (flapping, gliding, attacks, damage):

![Wyler frames](docs/wyler_all_frames.png)

## Development period

**July – November 2021**.

| Evidence | What it shows |
|---|---|
| GitHub repository creation date | 2021-07-08 |
| Git history of this repo (3 commits, all "Backup") | 2021-11-03, 2021-11-08, 2021-11-19 |
| Earlier local prototype ("Wyvern Chaos Old", not in this repo) | single commit "Versão 1", 2021-07-08, saved with IDE 2.3.3.574 |
| `MetaData.IDEVersion` in `Wyvern Chaos_2.yyp` | 2.3.6.595 (GameMaker Studio 2.3.6, a late-2021 release) |
| GameJolt | Not published (the developer profile lists other games only) |

## History (pre-AI project)

Developed in 2021 (roughly July – November: the GitHub repository dates from
2021-07-08 and the git history runs 2021-11-03 → 2021-11-19), when Dante was
15–16 years old, before he entered high school (IFBA Campus Seabra, Técnico em
Informática integrado, 2022). He had started programming on 21 November 2018
with a GameMaker course. All code here predates AI coding assistants
(ChatGPT launched on 30 November 2022).

## Project layout

| Folder | Contents |
|---|---|
| `objects/` | 87 objects (GML events) |
| `scripts/` | 27 helper scripts (maths, grids, sprite and obstacle helpers) |
| `sprites/` | 78 sprites (PNG frames + `.yy` metadata) |
| `rooms/rm_run` | the single gameplay room (592x288, view scaled to 2200x1080) |
| `notes/grids_notes` | design notes about the zone/obstacle data grids |
| `tools/make_previews.py` | generates the images in `docs/` |
