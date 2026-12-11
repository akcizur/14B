# District 14 Godot Remaster · Source Audit

**Audit type:** static source review of the Godot remaster branch.  
**Runtime status:** not executed in Godot during this review. Findings below are code-level risks to verify, not observed runtime failures.  
**Release status:** not ready for release candidate.

## High-priority findings

### 1. Main Street cross-section overlaps itself

In `godot/scripts/world_builder.gd`:

- Main Street road is 18 m wide, occupying approximately X = -9 to +9.
- Sidewalks are centred at X = ±5.2 m and are 3.4 m wide, so they sit inside the road footprint.
- Curbs are centred at X = ±3.55 m, also inside the road and sidewalk footprints.
- The road mesh is not assigned collision, while the sidewalk and curb are collidable.

**Impact:** the visible road, sidewalk and curb layers do not form a physically consistent street section. Player movement can disagree with the visible surface height and boundaries.

**Required correction:** derive one dimensioned cross-section from the selected frontage profile. Place road, curb, sidewalk and building setback in non-overlapping bands, then make the collision top surfaces match the visible surfaces. Keep the 18 m profile a study value until that drawing is approved.

### 2. Secondary branches intersect residential building footprints

The current building rows use Z positions `-94 + i × 23.5` and building depths of 16 or 19 m. The two branch roads are centred at Z = -52 m and +48 m and are 7 m wide. Those positions overlap the footprints of nearby row buildings around Z = -47 m and +47 m.

**Impact:** the branch geometry can cut through building collision volumes or facade masses rather than joining the Main Street through a clear gap.

**Required correction:** reserve actual junction parcels before placing buildings. Validate every branch road and its sidewalks against every building footprint in a top-down collision test. Preserve exactly three streets and stagger the branches.

### 3. Metal and accent materials are configured as transparent

The current `_mat(hex, alpha, roughness)` helper treats its second argument as alpha. Calls for `materials.metal` and `materials.accent` pass `0.0` as that argument, which makes those materials fully transparent. Those calls appear intended to describe roughness/metallic values instead.

**Impact:** intended metal rails, lamp details, accent surfaces and other visual cues can disappear.

**Required correction:** use an unambiguous material signature such as `_mat(hex, roughness, metallic, alpha)`, set `metallic` explicitly, and pass alpha only for glass or genuinely translucent materials.

### 4. Aerial guide levels are not validated against roofs or vehicles

The visual guide levels are +18 m and +22 m. Building placeholders reach up to 18 m, before roof parapets and other rooftop elements are considered. No flycar collision envelope or validated vertical clearance is present.

**Impact:** the lower guide level may intersect roof geometry and cannot yet be treated as a usable flight lane.

**Required correction:** measure the highest roof envelope, define a representative flycar bounding volume, and validate both guide levels with a minimum clearance margin before adding flight physics.

## Medium-priority findings

### 5. Building collision is a solid mass

The current residential facade mass is one collidable box. There are no actual door openings or traversable interiors in this baseline. The E action is a ray-based inspection interaction, not building entry.

**Required correction:** replace the placeholder collision mass with wall segments and measured openings when the reference house is rebuilt. Keep inspection interaction distinct from entering a building.

### 6. Road and sidewalk collision need a continuous walkable surface

The ground, road, sidewalk and curb use different heights and collision settings. A player route test must verify that the rendered road and footpaths match their collision surfaces, including branch junctions and curb transitions.

### 7. Habitat ribs are visual cues, not a ring model

The current distant beams are environmental placeholders. They do not establish the final enclosure outline, pressure system, gravity model or structural design. Do not document them as the definitive habitat ring.

## Existing scope that remains intentionally absent

- No missions, progression, economy or Rules World.
- No NPC simulation.
- No functional flycar driving.
- No save/settings system or accessibility panel.
- No audio implementation.
- No Windows/Linux export validation.
- No final measured reference-house interior.

These are not to be added as disconnected features before the street, reference building and movement/collision gates are stable.

## Verification sequence

1. Correct material argument semantics.
2. Draw and rebuild the Main Street cross-section with matching collision.
3. Move branch junctions into reserved gaps and validate all footprints.
4. Validate rooftop clearance against a defined flycar envelope.
5. Import and run in Godot 4.3+; fix all parser/runtime warnings and errors.
6. Test a complete walking route, pause, mouse capture and inspection interaction.
7. Only then begin reference-house interior traversal and vertical transport.

A successful web deployment of the existing Three.js project is not evidence that the Godot project has been imported, run or exported successfully.
