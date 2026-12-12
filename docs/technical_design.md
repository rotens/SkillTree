# Technical design — Flutter & Dart

**Version:** 0.2 · 2026-12-05 · Approved architecture; detailed implementation baselines remain subject to testing.

## 1. Constraints and scope

Android is the primary target; Windows is an additional development target. Flutter and Dart are selected. The app is local-first. The initial proposed milestone is a full-map graph proof of concept (PoC) using the bundled fixture and SVGs. No implementation or SDK installation has been performed. Linux and Web are possible future targets, not current deliverables. C++ and SDL3 in the fixture refer to the subject of study.

### Approved decisions (2026-12-05)

| Area | Selected decision |
|---|---|
| Stack | Flutter + Dart (previously approved) |
| Architecture | Modular Monolith, organized by features and layers |
| Data model | Separate tree definitions from user progress |
| Graph layout | Radial Layered DAG Layout; simple first implementation, iteratively improved |
| Rendering | Hybrid: Canvas for edges, widgets for nodes |
| State management | ChangeNotifier; no additional state-management framework |
| Persistence | JSON for the PoC, SQLite for a later version |
| Platforms | Android primary, Windows additional development platform |

These are binding project decisions unless explicitly revised. The specific algorithm parameters, package versions, class interfaces and release scope below are working baselines, not additional user approvals.

## 2. Logical components

| Component | Responsibility |
|---|---|
| Definition loader | Read, deserialize and validate a tree definition |
| Domain model | Nodes, groups, dependencies, mastery, projects and learning sessions |
| Progress repository | Durable state independent of the definition |
| Progression engine | Compute requirement satisfaction, target completion and available nodes |
| Discovery policy | Compute visibility independently of mastery and availability |
| Graph layout | Produce deterministic world-space node positions and edges |
| Graph viewport | Pan, zoom, fit, hit testing, selection and rendering |
| Asset resolver | Resolve logical icon IDs and handle missing illustrations |
| Presentation | Screens, node detail panel and session/challenge actions |

Use a feature-first modular monolith. Within `skill_tree`, separate presentation (Flutter widgets, graph and gestures), application (controller and use cases), domain (pure Dart models, rules and layout) and data (JSON loader, repository implementation and assets). The domain must not import Flutter, platform APIs or storage implementations. The controller depends on domain contracts; concrete storage is injected at the composition root. Keep the PoC small; do not scaffold empty future features.

Suggested paths after Flutter scaffolding (not existing files):

```text
lib/
  main.dart
  app/                 # App shell, theme, composition
  features/skill_tree/
    domain/            # Models, graph validation, layout, progression, repository contract
    application/       # SkillTreeController (ChangeNotifier)
    data/              # Definition loader, JSON progress repository, asset resolver
    presentation/      # Tree screen, viewport, painter, node widgets, details
test/                 # Mirror relevant feature folders
```

Prefer immutable definitions and progress snapshots, including unmodifiable collections. A competency definition can represent knowledge or skill; a project definition has checklist criteria rather than mastery. Keep view state (selected node, camera) separate from persisted progress. Build predecessor/successor indexes on load, retaining edge kind and threshold. Use maps keyed by node ID rather than relying on list order.

## 3. Current JSON contract

The authoritative fixture is `skill_trees/computer_graphics_2d_to_3d.json`. Preserve it unchanged until a deliberate format revision is approved. Version 0.1 is a working format, not a published JSON Schema.

### Top-level fields

| Field | Type | Meaning |
|---|---|---|
| `format_version` | string | Format version (`0.1` in the fixture) |
| `tree_id` | string | Stable tree identity |
| `name` | string | Display title |
| `description` | string | Tree description |
| `language` | string | Content language (`pl` in fixture; titles are English) |
| `groups` | array of objects | Group `id` and `name` |
| `mastery_scale` | object | String keys `0`–`5` mapping to level names |
| `progress_defaults` | object | Initial `mastery`, `xp`, `project_completed` |
| `nodes` | array of objects | Flat graph node definitions |

### Node fields

Common: `id`, `name`, `group`, `type`, `difficulty`, `description`, `prerequisites`.

- `id` is unique within a tree; group refers to a group ID.
- `type` is `knowledge`, `skill` or `project` in the fixture. `milestone` is a future concept, not a supported v0.1 fixture type.
- `difficulty` is an integer 1–5.
- Knowledge and skill: `target_mastery` (integer), `mastery_challenge` with `target_level` and string array `criteria`.
- Project: `completion_criteria` string array; no mastery target or mastery challenge.
- Each prerequisite has `node_id`, `kind` (`hard` or `soft`), and `min_mastery` (integer). The current contract references only knowledge/skill prerequisites. Project-completion prerequisites require a future format revision.
- The current JSON contains neither `icon` nor node positions. Do not require them during import.

Actual fixture: 25 nodes (7 knowledge, 15 skill, 3 projects), 4 groups, 44 edges (38 hard, 6 soft), 4 roots (`coordinates`, `vectors_2d`, `game_loop`, `matrices`). Counts are regression checks for this fixture, not limits on valid trees.

### Validation proposal

Reject unsupported versions, malformed JSON, missing required fields, invalid types/ranges, duplicate IDs, nonexistent group or prerequisite references, self-dependencies and cycles (including soft edges under the current DAG contract). Validate type-specific fields and requirement targets. Warn when a prerequisite requires a higher level than the prerequisite's default target: it can be legitimate, so do not treat it as inherently invalid. Do not silently drop malformed nodes or overwrite existing user progress. Validate completely before committing an import. A formal JSON Schema is deferred, as cross-reference validation needs application logic anyway.

## 4. Separate definitions from progress

The definition is static imported content. Use a composite identity `(tree_id, node_id)` for progress, because node IDs may repeat across trees. Persist user mastery, XP or project completion independently. Initial values come from `progress_defaults` only when there is no prior record.

Proposed conceptual records (not a database schema):

- Tree definition: original JSON or equivalent parsed representation, keyed by tree ID.
- Node progress: tree ID, node ID, mastery (where applicable), target override (optional), XP, project completion (where applicable).
- Criterion progress: tree ID, node ID, criterion reference, checked state; v0.1 indices only safe against the same immutable definition.
- Session: stable session ID, timestamp, activity type, optional duration and notes, XP award, associated skill(s).
- Discovery progress: separate set of revealed node IDs if persistent discovery is implemented.

Store progress locally and restore after process restart. JSON file storage is selected for the PoC and SQLite for a later release (proposed MVP transition). MVP should support atomic session recording and XP changes, with no duplicate award on repeated submission. Decide whether XP is derived from session records or maintained as a transactional aggregate; do not allow divergent totals. Do not initialize existing progress on startup or import. Target changes and mastery corrections must not fabricate sessions. Definition update/migration and backup/export formats are open; avoid destructive reimport behavior.

## 5. Graph layout — selected strategy, provisional algorithm

1. Construct directed edges from each prerequisite to its dependent node.
2. Topologically sort the graph using Kahn’s algorithm (working baseline); reject cycles in the complete hard + soft graph.
3. For each node compute hard depth: roots have depth 0; otherwise depth is one plus the maximum depth of hard prerequisites.
4. Use a synthetic visual center, place depth 0 nodes on the first ring, and map subsequent depths to increasing radii.
5. Allocate angular sectors by group, with width determined by node density. Within a sector and ring, use stable ordering and sufficient arc spacing. Optimize crossings or spread crowded rings as needed.
6. Render all actual hard and soft edges; soft edges do not determine radial depth. Keep labels upright and prioritize legibility over symmetry.

The radial layered strategy is approved; the concrete geometry solver is a starting point, not a final layout solver. Dense sectors, edges spanning groups and labels are the main risks. Test the actual 25-node fixture before adding sophisticated layout algorithms. Use stable ordering and layout coordinates so mastery updates do not reshuffle the map. Zoom/pan should transform a viewport, not recalculate graph topology. Compute geometry from the full definition, not current visibility or progress. Discovery should not reflow the graph; this is a working baseline to validate.

### Geometry contract (working baseline)

For node `v`, `depth(v) = 0` if it has no hard predecessors; otherwise `1 + max(depth(p))` over hard predecessors `p`. Kahn’s traversal and depth computation are O(V + E); placement and overlap handling have separate costs. Use stable tie-breaking by group and node IDs, including a deterministic sector order. Root nodes occupy a positive radius around a decorative center. Choose ring radii and sector widths with enough room for larger project nodes and labels; increase spacing rather than shrinking touch targets. Convert polar coordinates with `x = cx + r*cos(theta)` and `y = cy + r*sin(theta)` using a documented angle convention. The result should contain node positions, sizes and scene bounds; edges refer to actual graph endpoints. Check finite positions, overlap and reproducibility. Soft edges can point inward or across rings. Crossing minimization and advanced routing are deferred until visual evidence warrants them.

### Viewport and interaction

Keep graph coordinates separate from screen coordinates. Transform both node positions and edges consistently. Convert touch coordinates back to world coordinates for hit testing, or perform equivalent screen-space hit testing. Keep pinch zoom anchored around the gesture focal point where feasible. Bound zoom and offer fit-to-view. Treat icon, frame, status badge and label as separate rendering layers. Consider performance on an actual Android phone before optimizing prematurely.

Hybrid rendering is selected. Proposed Flutter structure: `InteractiveViewer` with a `TransformationController` wraps a finite scene `SizedBox` and `Stack`. `CustomPaint` draws background and hard/soft edges; `Positioned` node widgets render frames, `SvgPicture`, labels and mastery indicators. Both layers share world coordinates and the same transform. Use widget gesture handling and semantics for node selection; `toScene` can convert viewport-local coordinates for any custom hit testing. Provide fit/reset controls, bounded zoom and mouse/touch navigation. Do not recalculate geometry, reparse SVGs or write progress on camera movement. Use `shouldRepaint` and profiling before adding caching or culling. Keep edge styling responsive to progress.

### Controller and persistence (working baseline)

Use `ChangeNotifier` in the application layer, with `ListenableBuilder` or equivalent Flutter listeners in the presentation layer. Keep camera state in its own `TransformationController`. Local transient UI state may use `setState`. Domain logic validates user actions independently of Flutter. For PoC mastery changes, serialize writes, persist the proposed immutable snapshot, then publish the new state and notify listeners. On failure retain the last committed state, surface an error and allow retry. Prevent lost updates by serializing the read-modify-write operation, not just file writes.

Define a small pure Dart `ProgressRepository` contract (e.g. `Future<TreeProgress> load(String treeId)` and `Future<void> save(TreeProgress progress)`). Inject a JSON implementation into the controller. Use `path_provider` and `dart:io` for a writable app-data location on Android and Windows; never modify bundled assets. Suggested save envelope: `save_version`, `trees`, tree IDs, `nodes`, node IDs, mastery and other applicable progress fields. Do not invent project mastery or implement deferred XP awards. Validate saved data; missing file is a first-run case, corrupted file is an error, not permission to silently reset. Use a temporary file, flush and a tested replacement/recovery strategy; do not assume rename is crash-atomic on every platform. Keep a recoverable prior copy where required. Later SQLite implementation should preserve the contract and migrate existing data explicitly. Database package and schema remain open. Web will need a separate storage implementation.


## 6. Asset integration

Source icons: `assets/icons/graphics/<node_id>.svg`; manifest: `assets/icons/icon_manifest.json`. Every fixture node maps to a distinct existing SVG. The manifest contains logical IDs such as `graphics/delta_time`, not Android-specific resource IDs. For this tree, use the manifest or its deterministic naming convention. Do not apply a global node-ID mapping to unrelated imported trees, where IDs can collide. A future optional explicit `icon` property is not present in the fixture.

Missing artwork must fall back to a generic symbol; it must never prevent import. Generic fallback assets are not included in this package and may be implemented by the app. No SVG contains progression frames or badges. Apply status styling in the UI and keep original SVGs as source assets. Use `flutter_svg` as the proposed package for rendering the existing assets. Register asset directories and the fixture/manifest in `pubspec.yaml` during scaffolding; verify the actual SVGs on Android and Windows. Do not assume preview images or platform-native vector drawables are interchangeable with the SVG sources.

## 7. Tests and acceptance

- Fixture load: correct counts, root IDs, groups and all prerequisite references; asset coverage 25/25.
- Validation: malformed JSON, duplicate IDs, nonexistent references, unsupported type/version, out-of-range values and cycles fail clearly.
- Domain: hard prerequisites use AND, soft do not gate; equality satisfies minimum mastery; no XP-driven mastery; target and mastery independent; projects do not use mastery.
- Layout: deterministic for a fixed definition; hard edges run outward by depth; nodes and labels remain usable; no synthetic root added to stored data.
- Interaction: pan, pinch zoom, fit, select, inspect correct node; progress edit reflected without reflow.
- Storage: edit mastery, kill/reopen app, verify progress; import failure does not alter existing state.
- MVP expansion: sessions, challenge criteria, project completion, discovery toggle and full-map mode preserve state and avoid duplicate XP.

## 8. Open decisions

Flutter/Dart and package versions, Android SDK range, exact layout geometry and label collision heuristics, SQLite package/schema and migration, import/version migration, discovery thresholds, mastery gating details, XP allocation and target-edit policy. The proposed PoC scope and Codex collaboration mode have not been separately approved. Resolve material issues before implementing affected features; defer others until evidence from the PoC is available. See `technology_stack.md` and `implementation_plan.md`.
