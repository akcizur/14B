# District 14: Godot Remaster

**Status:** first playable source slice committed on a dedicated branch; Godot runtime verification pending.  
**Engine target:** Godot 4.3+  
**Visual direction:** low-poly retro-futurist Czechoslovak residential habitat.

## Why a parallel project

The repository's existing root application is a Three.js/Vite browser sandbox. The Godot remaster lives in `godot/` so the existing browser build, assets and workflows are not overwritten. The two projects share the world design, not runtime code.

## World translation

- Main Street remains the dominant long axis with building rows on both sides.
- The blockout contains exactly three streets: Main Street and two short, staggered branches. They do not form a grid.
- Building language references 1950–1975 Czechoslovak housing estates: concrete, muted plaster, horizontal facade bands, repetitive windows, loggias and simple rooflines.
- The city is vertically layered; the parked hovercraft signals the later aerial mobility layer without prematurely implementing flight physics.
- The habitat is suggested by distant structural ribs and artificial atmospheric lighting. The enclosure shape, pressure system and gravity model are not declared canon by this blockout.
- Gameplay remains Free Play / Sandbox. No missions or progression have been added.

## Reference dimensions

The existing measured reference house is approximately 13.4 m high, 9.32 m wide and 5.17 m deep. The Godot blockout uses these as visual proportions, with floor level references at 0.00, 3.30, 5.77, 8.28 and 11.95 m. The procedural shell is an approximation, not a conversion of the original GLB mesh.

## Architecture

- `scenes/main.tscn`: runtime root.
- `scenes/player.tscn`: CharacterBody3D player and interaction ray.
- `scripts/game.gd`: world construction, environment, houses, interior, hovercraft and session flow.
- `scripts/player.gd`: first-person controller and interaction dispatch.
- `scripts/door.gd`: entrance interaction.
- `scripts/ui.gd`: start/pause UI.

## Verification boundary

The source has been authored through the GitHub repository API. It has not been opened in Godot in this environment. Parser, runtime, collision, input and export validation remain required. See `godot/RELEASE-CHECKLIST.md`.
