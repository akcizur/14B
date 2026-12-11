# DISTRICT 14 · Godot Remaster

Standalone Godot 4 project for the low-poly remaster of the District 14 free-roam sandbox.

## Requirements
- Godot 4.3 or newer.
- Compatibility renderer is the default.
- No external plugins, packages, network calls, or downloaded runtime assets.

## Run
1. Open this godot/ folder in Godot Project Manager.
2. Import project.godot.
3. Press F6/F5 or the Play button.

The first playable blockout is generated procedurally from local GDScript. No external model import is required.

## Controls
| Key | Action |
|---|---|
| WASD / arrows | Walk |
| Mouse | Look |
| Shift | Run |
| Space | Jump |
| E | Inspect a nearby object |
| Esc | Pause / release mouse |

## Current scope
- First-person free-roam sandbox.
- Low-poly residential street with buildings on both sides.
- Main Street and two short secondary street branches.
- Basic building, sidewalk, curb and street-furniture collisions.
- Two provisional aerial guide levels.
- Artificial-sky lighting study and distant habitat structural cues.
- Interaction prompt and pause overlay.

This is a playable foundation / vertical-slice blockout, not a content-complete commercial release. Missions, progression, economy, combat, save system, NPC simulation, and flycar driving are not implemented yet.

## Design notes
- The exact-three-street world hierarchy is retained.
- Branch locations and the 18 m Main Street profile are study placeholders, not approved canon.
- The ring habitat silhouette is not locked to a torus, dome, or rotating ringworld.
- Building masses are low-poly placeholders. The measured reference-house interior is not yet recreated.

See ../docs/GODOT-REMASTER-PLAN.md.
