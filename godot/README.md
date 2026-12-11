# DISTRICT 14: Godot Remaster

Standalone Godot 4 project for the low-poly, first-person District 14 sandbox. The existing Three.js/Vite project remains intact at the repository root.

## Requirements

- Godot **4.3 or newer**
- Desktop target: Windows, Linux and macOS
- Renderer: Compatibility / OpenGL 3 for broad hardware support

## Run

1. Open Godot Project Manager.
2. Choose **Import**.
3. Select `godot/project.godot`.
4. Import and open the project.
5. Press **F6** or **F5** to run the main scene.

No external asset pack, network access, package manager or import step is required. The initial world is built from native Godot primitives and scripts.

## Controls

| Input | Action |
|---|---|
| WASD / arrows | Move |
| Mouse | Look |
| Shift | Run |
| E | Interact with the reference entrance |
| Esc | Pause / resume |
| Mouse click | Capture pointer after opening the world |

## Current playable scope

- First-person walking sandbox with collision and mouse look.
- Long residential Main Street with buildings on both sides.
- Exactly three streets in the blockout: one Main Street and two short, staggered branches.
- Four-storey low-poly residential architecture with balconies, windows, entrance canopies and a restrained retro-futurist material palette.
- A simple walkable reference entrance hall and an interactive door.
- Distant habitat structural ribs and controlled artificial sky.
- Pause/menu layer and a minimal HUD.
- Parked low-poly hovercraft as a visual scale and technology cue.

## Design constraints

- The world is an artificial habitat in space, not an ordinary Earth town.
- Architecture references Czechoslovak residential construction from 1950–1975.
- Technology is restrained and integrated into everyday infrastructure.
- Main Street is the dominant longitudinal axis. Do not generate a street grid or extra parallel roads.
- No missions, scoring, economy or forced progression. This remains Free Play / Sandbox.
- The ring/habitat is only hinted at through distant structure; its exact physical form and gravity mechanism remain undecided.

## Important status note

This is the first Godot gameplay remaster slice, not yet a verified commercial/release build. It has not been run in the Godot editor or tested on Windows/Linux in this session. See [release checklist](RELEASE-CHECKLIST.md) for what remains before tagging a public release.
