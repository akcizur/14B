# District 14 · Godot Remaster Plan

**Status:** implementation baseline created on a dedicated branch  
**Engine target:** Godot 4.3+  
**Rendering:** Compatibility renderer by default  
**Units:** metres  
**Game mode:** Free Play / Sandbox only

## Purpose
The Godot remaster is a separate game implementation inside godot/. It does not replace or silently remove the existing Three.js + Vite version. The web edition remains intact while the Godot edition becomes the native-game target.

## World principles
- District 14 is a compact artificial urban habitat in outer space.
- The world has exactly three streets: one dominant Main Street and two secondary streets.
- Main Street is a long residential axis with building rows on both sides.
- Architecture is rooted in Czechoslovak housing and civic architecture from 1950–1975.
- Technology is restrained and integrated into everyday infrastructure.
- Vertical urban transport and hover/flycars are part of the world concept.
- Habitat enclosure and artificial atmosphere remain environmental context; their final engineering model is open.
- No Rules World, missions, scoring, economy, or progression is introduced.

## Implemented in this baseline
- Godot 4 project configuration and main scene.
- Procedurally generated low-poly street blockout.
- First-person CharacterBody3D movement, mouse look, gravity, jump and run.
- Basic ray-based inspection interaction.
- Pause overlay and HUD.
- Local geometry and materials generated at runtime.

## Provisional values
| Element | Value | Status |
|---|---:|---|
| Main Street profile | 18 m | Study candidate, not canon |
| Road carriageway | 7 m | Provisional blockout |
| Building frontage setback | 2.8 m from sidewalk edge | Provisional |
| Air guide levels | 18 m / 22 m | Visual guide only |
| Playable slice length | 210 m | Prototype scale |
| Building count | 18 | Placeholder density |

The current branch topology uses two staggered short branches. This is a working blockout interpretation, not an approved final masterplan.

## Required next stages
1. Run the project in Godot and resolve parser/import/runtime errors.
2. Replace generic building boxes with the measured reference-house shell and dimension-matched floor/stair/interior geometry.
3. Reconcile road width, sidewalk width, setbacks and street profile with Masterplan Study C.
4. Add safe door interaction and real enter/exit interior traversal.
5. Implement pedestrian agents and a flycar prototype only after aerial clearances are validated.
6. Add save/settings, audio, accessibility, input remapping and export presets.
7. Perform desktop and low-end hardware performance passes.
8. Create reproducible Windows and Linux export builds after a real Godot editor validation pass.

## Release gate
A release candidate must pass Godot editor import with no parse errors, clean launch/restart, movement/collision/pause/mouse tests, complete route traversal, visual review from ground/roof/aerial viewpoints, Windows/Linux export tests, and asset-license review.

No export binary is claimed by this documentation commit.
