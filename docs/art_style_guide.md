# Scientific Constellations — Art Style Guide

**Version:** 0.2 (integration status update; artistic rules unchanged)  
**Status:** Working design specification  
**Platform:** Android-first; Windows development target  
**Scope:** Skill Tree module, node illustrations, graph presentation, and related UI

## 1. Purpose and design direction

Scientific Constellations is a visual language for a gamified personal development application. It combines astronomical atlases, scientific diagrams, engineering drawings, and strategy-game technology trees.

The central metaphor is **illuminating a map of knowledge**. As users acquire knowledge and skills, new nodes and connections become visible, creating an increasingly rich personal constellation.

The interface should feel exploratory, precise, calm, and rewarding. It should not resemble a conventional productivity dashboard, a fantasy spell tree, or a neon-heavy science-fiction HUD.

### Artistic principles

- **Scientific, not magical.** Draw inspiration from mathematics, science, engineering, and exploration.
- **Symbolic, not realistic.** Represent concepts through recognizable visual metaphors rather than realistic depictions.
- **Geometric, not decorative.** Use geometry and purposeful structure instead of unnecessary ornamentation.
- **Dark, but not gloomy.** Create a calm, spacious dark environment.
- **Glowing, not neon.** Use restrained illumination to communicate meaningful events and progress.
- **Meaningful color.** Colors convey information rather than arbitrary decoration.
- **Consistent, but not repetitive.** Maintain a shared visual grammar while giving individual skills distinct identities.

### Visual references

- Astronomical atlases: constellations, spatial composition, subtle celestial grids.
- Scientific and engineering diagrams: precision, geometry, and conceptual illustrations.
- Stellaris: visual identities of individual technologies.
- Path of Exile: graph exploration, branching paths, and illuminated connections.

These are references for principles, not assets or interfaces to reproduce directly.

## 2. Skill Tree composition

The selected layout is a **Radial Skill Tree**. The graph expands outward from a central visual emblem.

- The center represents the tree as a whole; it is not an additional skill or prerequisite.
- Radial distance generally represents dependency depth, calculated from hard prerequisites.
- Angular sectors represent groups or specializations. Sector widths may vary with the number and distribution of nodes.
- Nodes may have multiple prerequisites. Preserve the underlying directed acyclic graph (DAG), even when this produces imperfect symmetry.
- Minimize overlapping nodes, labels, and crossing edges. Readability takes precedence over geometric symmetry.
- A soft prerequisite must not determine hard dependency depth or block progression.
- Use subtle concentric rings, sparse star-like points, or faint guide lines as optional background decoration. They must not compete with the graph.
- Keep node labels readable and upright, regardless of angular position.

### Connections

| Connection | Visual treatment |
|---|---|
| Hard prerequisite | Solid line |
| Soft prerequisite | Dashed line |
| Satisfied prerequisite | Brighter, subtly illuminated line |
| Unsatisfied prerequisite | Muted line |
| Connection to an undiscovered placeholder | Faint line, visually distinct from ordinary available paths |

Line style communicates dependency type; brightness communicates satisfaction. If a direction indicator is needed, use a small, unobtrusive arrow or a highlighted path on selection.

## 3. Color palette

The following palette is the initial design baseline. Treat these values as centralized theme tokens, not colors to duplicate throughout individual assets.

### Environment

| Token | Hex | Usage |
|---|---|---|
| `background` | `#0B1019` | Main canvas and graph background |
| `surface` | `#151E2C` | Panels, sheets, and node interiors |
| `border` | `#344358` | Neutral boundaries and separators |
| `text_primary` | `#DCE6F4` | Main text and labels |

### Progression

| Token | Hex | Usage |
|---|---|---|
| `undiscovered` | `#465267` | Unknown node placeholders |
| `locked` | `#687386` | Discovered nodes with unmet hard prerequisites |
| `available` | `#A5B6CE` | Accessible, not yet started |
| `in_progress` | `#79B2EF` | Active learning or partial progress |
| `target_reached` | `#78C9A6` | Target mastery achieved; completed projects |
| `mastered` | `#DEB76C` | Highest mastery level and exceptional achievements |

Gold should be rare. Do not use it to imply that an unfinished project is already mastered. Project and milestone types can be distinguished through size, shape, or secondary ornamentation; the progression color remains meaningful.

Avoid red as an indicator of absent or neglected progress. Unlearned skills represent opportunities, not failures. Red may still be used for genuine errors or destructive actions in the interface.

Use color together with icons, outline styles, text, or other non-color cues. Do not rely on color alone to communicate status. Muted graph colors are not automatically suitable for small text; use sufficiently contrasting label colors.

## 4. Node illustration style

Every node should have a small **conceptual illustration** that refers to the topic it represents. Generic UI icon libraries may be used for navigation and fallback assets, but custom illustrations provide the visual identity of the knowledge map.

### Rule 1 — One illustration, one concept

Represent a single central idea. Do not attempt to summarize an entire lesson in an icon.

For example, a vector can be represented by an arrow originating in a coordinate system. Multiple equations, labeled angles, a dense grid, and unrelated arrows would reduce clarity.

### Rule 2 — Geometry over realism

Build illustrations from lines, circles, arcs, arrows, polygons, simple grids, and geometric solids.

Avoid photorealism, realistic textures, elaborate shadows, noisy backgrounds, and decorative details without conceptual meaning.

Illustrations should resemble carefully composed scientific diagrams with a distinct artistic character.

### Rule 3 — At most three informational layers

1. **Construction:** a minimal supporting structure, such as coordinate axes, a grid, or an outline.
2. **Primary motif:** the main concept, emphasized through line weight or a restrained accent.
3. **Supporting detail:** optional information, such as a dashed projection line or a direction marker.

Not every illustration needs all three layers. The primary motif must remain identifiable on its own.

### Rule 4 — Artwork is independent of progression state

An asset represents the concept, not the user's current progress.

Do not bake any of the following into the SVG:

- The node's outer frame or background.
- Lock, checkmark, or mastery badges.
- Skill XP, mastery levels, progress bars, or target indicators.
- Status-specific glow, opacity, or border colors.
- Node labels or UI controls.

The application generates these dynamically. A single asset must support locked, available, in-progress, completed, and mastered appearances.

### Rule 5 — Design for small sizes

Test illustrations at approximately **24, 48, 96, and 144 px** as visual reference sizes. In the Android UI, use density-independent sizing appropriate to the device.

The core silhouette should remain recognizable at normal graph zoom. Tiny overview representations may replace detailed artwork with a simplified symbol or a point.

Avoid relying on tiny letters, subtle texture, very thin lines, or intricate internal details.

### Rule 6 — Prefer meaningful visual metaphors

Whenever possible, use a motif that explains or evokes the actual concept rather than a generic decorative image.

| Skill | Suggested motif |
|---|---|
| 2D Vectors | Coordinate axes and a prominent vector arrow |
| Matrix Mathematics | Bracketed grid with a few emphasized cells |
| Delta Time | Stopwatch or time interval marker |
| Game Loop | Circular arrows surrounding a simple update/render symbol |
| Frame-independent Movement | Moving object, direction arrow, and restrained motion marks |
| Collision Detection | Two overlapping geometric shapes |
| 2D Transformations | Original and transformed shapes with a rotation or translation arrow |
| 3D Projection | Wireframe solid and projection plane connected by guide lines |
| Triangle Rasterization | Triangle outline over a grid of filled pixels |
| Depth Buffer | Overlapping surfaces and a depth comparison motif |
| Surface Normals | Triangle with a perpendicular arrow |
| Flat Shading | Geometric solid with distinct, uniformly shaded faces |
| Multithreading | One execution path branching into concurrent paths |
| Group Theory | Symmetric geometric figure and a transformation arrow |
| Quantum Mechanics | Stylized wave packet |

These are starting concepts, not mandatory final compositions. Scientific accuracy should not be sacrificed for ornamentation.

## 5. Technical artwork specification

| Property | Requirement |
|---|---|
| Source format | SVG |
| Canvas | `viewBox="0 0 64 64"` |
| Aspect ratio | 1:1 |
| Background | Transparent |
| Internal padding | Approximately 8 SVG units on each side |
| Main stroke width | 2–2.5 SVG units |
| Supporting stroke width | 1–1.5 SVG units |
| Line caps | Rounded |
| Line joins | Rounded by default |
| Color | Monochrome with an optional secondary accent |
| Text | Avoid except essential, recognizable scientific symbols |
| Shadows | None |
| Gradients | None by default; exceptionally subtle gradients may be considered for special artwork |
| Outer node frame | Generated by the application |
| Glow and state effects | Generated by the application |
| Progress indicators | Generated by the application |

### Asset compatibility

Keep SVGs self-contained and simple. Prefer basic paths and geometric primitives, solid fills, and strokes. Avoid scripts, external resources, embedded fonts, and dependencies on browser-specific CSS or complex SVG filters. The proposed Flutter SVG integration uses `flutter_svg`; runtime behavior on Android and Windows remains to be verified.

A neutral monochrome base should support runtime tinting. If using a secondary accent, keep it restrained and ensure that it does not conflict with progression colors. The exact tinting mechanism is an implementation decision.

## 6. Node hierarchy and states

### Node types

The graph should communicate importance through relative size and visual hierarchy.

| Node type | Suggested relative size | Character |
|---|---:|---|
| Knowledge | 1.00× | Simple conceptual symbol |
| Skill | 1.15× | Practical, recognizable illustration |
| Project | 1.50× | More distinctive project illustration |
| Milestone | 1.80× | Unique, representative emblem |

These ratios are provisional and should be tested on a phone. Keep touch targets accessible even when the visible symbols are small. A project may have a larger or more elaborate emblem, but its completion state must remain distinguishable from its type.

### Progression appearance

| State | Frame and illustration treatment | Additional cue |
|---|---|---|
| Undiscovered | Faint or dashed placeholder | Question mark; no concept illustration |
| Locked | Muted, low-emphasis treatment | Lock symbol or equivalent |
| Available | Neutral, readable frame | Open/available status |
| In Progress | Blue frame and visible illustration | Mastery indicator |
| Target Reached | Green frame, restrained glow | Checkmark |
| Mastered | Gold frame, distinctive subtle halo | Star or equivalent |

Use a five-segment mastery indicator where appropriate. Display actual mastery separately from the target mastery level; reaching a target of level III does not imply level V. Projects and milestones use completion indicators rather than a five-level mastery scale.

The visual progression states are derived from user progress and prerequisite satisfaction. Discovery visibility is a separate concern: a discovered node can still be locked.

## 7. Gradual Discovery (Fog of War)

**Selected behavior:** Gradual Discovery, with an option to reveal the full map.

| Discovery phase | Presentation |
|---|---|
| Hidden | No visible node or identifiable label |
| Unknown | Faint placeholder with a question mark; nearby future possibilities become visible |
| Discovered | Actual concept illustration and name become visible; the node may be locked or available |
| Completed | The discovered node shows the applicable completion or mastery state |

Avoid dramatic fog textures or visual clutter. The experience should feel like discovering new stars or regions on a knowledge map.

Full-map mode should reveal the underlying structure for educational planning without changing mastery, prerequisite satisfaction, or earned progress. The exact rules determining when a placeholder becomes visible and when a node is discovered remain to be defined in the gameplay specification.

## 8. Typography

| Usage | Proposed typeface |
|---|---|
| Tree titles and major headings | Space Grotesk |
| UI labels, descriptions, and body text | Inter |
| Numeric and technical information | JetBrains Mono |

Use a clear hierarchy between tree titles, group names, node labels, and metadata. Monospaced typography should be reserved for short technical data, not long descriptions.

Avoid exaggerated science-fiction typefaces, extensive uppercase body text, and excessive letter spacing. Verify that the chosen fonts support both English and Polish content.

## 9. Animation and motion

The graph should remain calm and mostly static during ordinary use. Motion is reserved for meaningful actions and progression events.

### Mastery upgrade / unlock sequence

1. The upgraded node changes to the appropriate progression color.
2. A restrained pulse or halo emphasizes the achievement.
3. Light travels briefly along newly satisfied outgoing connections.
4. Newly available nodes are highlighted, provided all hard prerequisites are satisfied.
5. Newly discovered nodes or placeholders fade into view when the discovery rules allow it.

Target duration for the complete sequence: approximately **0.5–1.5 seconds**.

Avoid continuous flashing, persistent pulsing, excessive particles, screen shake, or animations that delay normal interactions. Support reduced-motion preferences and allow immediate interaction after an upgrade.

## 10. Asset organization and fallback behavior

Build a reusable asset library rather than requiring every node to have unique artwork from day one.

- **Generic icon:** fallback for nodes without specific artwork.
- **Reusable illustration:** common concepts such as vectors, matrices, clocks, or processors.
- **Custom artwork:** distinctive illustrations for particular skills, projects, and milestones.

Proposed directory structure (logical source layout, not a finalized Android resource directory):

```text
assets/
└── icons/
    ├── common/
    │   ├── knowledge.svg
    │   ├── skill.svg
    │   ├── project.svg
    │   └── milestone.svg
    └── graphics/
        ├── vectors_2d.svg
        ├── delta_time.svg
        ├── matrices.svg
        ├── collision.svg
        └── wireframe.svg
```

A future revision of the tree definition may reference an illustration through an optional logical asset ID:

```json
{
  "id": "delta_time",
  "name": "Delta Time",
  "type": "knowledge",
  "icon": "graphics/delta_time"
}
```

This is an illustrative fragment, not a complete valid node definition or a change to the existing JSON schema.

If the `icon` field is absent or the referenced asset cannot be resolved, use the generic icon for the node type. Missing artwork must never prevent importing a tree or displaying a node.

## 11. Initial Art Style Reference Pack

Historical reference-pack plan: eight representative illustrations were proposed before producing artwork for all 25 nodes in *Computer Graphics: From 2D to 3D*. The accepted 25-icon minimalist SVG pack now supersedes this stage. Use the actual asset manifest, not the historical filenames below.

| Asset | Concept | Design goal |
|---|---|---|
| `vectors_2d.svg` | 2D Vectors | Mathematical symbolism |
| `matrices.svg` | Matrix Mathematics | Abstract structure |
| `delta_time.svg` | Delta Time | Intangible concept |
| `collision.svg` | Collision Detection | Object interaction |
| `projection_3d.svg` | 3D Projection | Spatial construction |
| `triangle_rasterization.svg` | Triangle Rasterization | Algorithm representation |
| `bouncing_balls.svg` | Bouncing Balls | Small project illustration |
| `software_renderer_3d.svg` | 3D Software Renderer | Major project illustration |

Review them together on the same dark canvas, inside consistent node frames, at multiple scales and progression states. Refine the style before expanding the library.

## 12. Acceptance checklist for new illustrations

An illustration is ready for inclusion when:

- [ ] It represents the intended concept clearly and accurately.
- [ ] It has one dominant visual motif and at most three informational layers.
- [ ] It follows the 64 × 64 SVG canvas, padding, stroke, and transparency conventions.
- [ ] It has no baked-in frame, label, badge, glow, or progress state.
- [ ] It remains recognizable at normal graph size and has an appropriate small-scale representation.
- [ ] It is legible on the dark application background.
- [ ] Its appearance is compatible with runtime progression styling.
- [ ] It has no external dependencies and can be processed by the selected Android asset pipeline.
- [ ] It is visually consistent with the approved reference pack.
- [ ] It has a stable, descriptive asset identifier using lowercase snake_case.

## 13. Implementation guidance for Codex

When implementing the art direction:

- Keep palette tokens, node styling, and animation parameters centralized in the UI theme or a dedicated design system.
- Separate concept artwork from node frames, state indicators, labels, and interaction handling.
- Treat the graph layout, progression state, discovery state, and asset resolution as separate responsibilities.
- Preserve the dependency graph when computing or rendering radial positions.
- Provide generic asset fallbacks and avoid hard-coding artwork for only the initial Computer Graphics tree.
- Validate the supplied full illustration library in actual Flutter node rendering before creating additional artwork.
- Do not introduce gameplay changes or redesign the tree-definition format solely to implement this art guide.

## 14. Decision status

**Selected by the user:** Android platform, radial Skill Tree layout, topic-specific node illustrations, and Gradual Discovery with full-map viewing available.

**Proposed art direction:** Scientific Constellations, the palette, SVG conventions, typography, node size ratios, state treatments, animation timing, and reference pack. These form the working baseline and may be refined after visual testing.

**Current technical status:** Flutter/Dart, Android-first with Windows development, radial layered DAG strategy and hybrid rendering are selected. The 25-icon SVG pack is accepted; `flutter_svg` is proposed. Exact layout geometry, discovery thresholds, later data schema and runtime asset behavior remain open. See `technical_design.md`. No app implementation or device testing has been performed.
