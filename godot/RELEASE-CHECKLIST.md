# District 14 Godot: Release Checklist

This checklist distinguishes implemented source from release validation. Do not call the project a verified release until the manual and automated checks below have been completed in Godot.

## Implemented in source

- [x] Godot 4 project manifest and main scene.
- [x] Native procedural low-poly environment; no external runtime downloads.
- [x] First-person player controller, collision, gravity, mouse look and run.
- [x] Main Street with two staggered branches.
- [x] Residential rows on both sides of Main Street.
- [x] Four-storey visual reference architecture.
- [x] Simple interior entry hall and interactive entrance.
- [x] Hovercraft prop.
- [x] Start menu, pause menu and quit action.
- [x] Czech/English-independent icon-free UI labels (English baseline).
- [x] Documentation and control reference.

## Required before release

- [ ] Import project in Godot 4.3+ and resolve parser/import errors.
- [ ] Run the main scene at 1280×720 and 1920×1080.
- [ ] Verify player movement, gravity, collision and mouse capture.
- [ ] Verify the entrance raycast and in/out transition.
- [ ] Verify pause/resume and window focus behaviour.
- [ ] Verify all three streets are connected and navigable.
- [ ] Inspect building collision, stairs, balconies and facade alignment.
- [ ] Add a settings panel for sensitivity, audio and graphics quality.
- [ ] Add gamepad input and remappable controls.
- [ ] Add proper audio ambience and interaction sounds.
- [ ] Add save/load for settings and spawn position.
- [ ] Create Windows and Linux export presets and test exported builds.
- [ ] Confirm asset provenance/licensing before adding any third-party models.
- [ ] Capture actual in-engine screenshots and attach them to the release notes.

## Release policy

A successful source commit is not a successful Godot build. A successful editor import is not a visual QA pass. A downloadable archive must be generated from an exported and tested build, not from an unverified source tree.
