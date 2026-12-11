# District 14 Godot Remaster · Release Checklist

**Current status:** playable-foundation source branch; not a release candidate.  
**Engine:** Godot 4.3+ / Compatibility renderer.  
**Mode:** Free Play / Sandbox.

## In the current source baseline

- [x] Separate Godot project under `godot/`, preserving the Three.js edition.
- [x] Procedural low-poly residential street blockout.
- [x] First-person movement, mouse look, gravity, run and jump.
- [x] Basic ray-based world inspection.
- [x] HUD and pause overlay.
- [x] Two provisional secondary street branches.
- [x] Provisional aerial guide levels.
- [x] Artificial-sky lighting and distant habitat structural cues.
- [x] Local procedural materials and geometry; no external runtime downloads.
- [x] World design and release plan documented.

## Required before release candidate

### 1. Engine and runtime validation
- [ ] Import with Godot 4.3+ without parser/import errors.
- [ ] Run the main scene in the editor and as a standalone process.
- [ ] Verify keyboard, mouse capture, jump, pause and window focus.
- [ ] Verify collision and walkability across the complete playable route.
- [ ] Verify the HUD and interaction prompt at 1280×720 and 1920×1080.
- [ ] Run the automated Godot import and smoke-test workflow.

### 2. World and architecture
- [ ] Reconcile the 18 m study profile with Masterplan Study C; do not treat it as approved canon.
- [ ] Correct the road/sidewalk/curb cross-section so surfaces do not overlap and all transitions are traversable.
- [ ] Verify the two branch streets do not intersect building footprints and do not form a grid.
- [ ] Replace generic building masses with the measured reference-house dimensions.
- [ ] Rebuild real facade openings, glazing, entry, interior slabs, stair flights and landings.
- [ ] Verify exterior/interior dimensions and collision in the same metre coordinate system.
- [ ] Review the habitat silhouette and atmospheric horizon from ground, roof and elevated views.

### 3. Gameplay and usability
- [ ] Implement a safe enter/exit flow for the reference building.
- [ ] Add a settings screen: mouse sensitivity, audio, graphics and accessibility.
- [ ] Persist settings and a safe player spawn using ConfigFile.
- [ ] Add gamepad support and remappable controls.
- [ ] Add restrained ambience and interaction audio.
- [ ] Add NPC behaviour only after the street and collision layout are stable.
- [ ] Implement hover/flycar driving only after air-lane clearances and collision envelopes are measured.

### 4. Distribution
- [ ] Add Windows and Linux export presets.
- [ ] Install and verify Godot export templates.
- [ ] Produce Windows and Linux builds from the same tagged source commit.
- [ ] Test clean launch, restart and quit on each target.
- [ ] Verify asset provenance and licences before adding third-party models.
- [ ] Capture actual in-engine screenshots and attach them to release notes.
- [ ] Tag a version only after all required checks pass.

## Release integrity

A successful GitHub Actions workflow is not a visual QA pass. A successful editor import is not a platform export test. Do not describe this project as a complete release or provide a binary until the required gates above have been completed.
