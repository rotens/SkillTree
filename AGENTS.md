# Agent instructions

## Project context

This is a Flutter/Dart personal-development game with Android as the primary platform and Windows as an additional development target. Its long-term modules are Skill Tree, Quest Board and Civilization. Only Skill Tree is in initial implementation scope. The project is not scaffolded yet; this package is a design and asset starter.

Before editing, read `README.md`, `docs/roadmap.md`, and the documents relevant to the task. For graph/UI work, read `docs/ui_ux_design.md` and `docs/art_style_guide.md`; for progression and data work, read `docs/skill_tree.md` and `docs/technical_design.md`. Inspect the actual fixture and asset manifest rather than guessing field names.

## Decisions and constraints

Approved architecture (2026-12-05):

- Modular Monolith, feature-first organization with presentation, application, domain and data layers.
- Pure Dart domain logic; separate static definitions and user progress.
- Radial Layered DAG Layout; start simple and refine based on visual tests. Stable geometry across progress and viewport changes.
- Hybrid rendering: Canvas/CustomPainter for edges; Flutter widgets for nodes.
- ChangeNotifier for feature state, without an additional state-management framework.
- JSON progress storage for PoC; SQLite for a later version, through a repository contract.
- Android primary; Windows additional development target. Flutter and Dart are already selected.

Read `docs/technology_stack.md` and `docs/implementation_plan.md` before scaffolding. Package choices and exact parameters are proposed unless labeled Selected. The proposed PoC scope and supervised collaboration mode await separate confirmation. Do not expand an authorized task into implementation of the entire roadmap.

- Preserve the selected radial graph, topic-specific illustrations, minimalist SVG artwork and Gradual Discovery with optional full-map viewing.
- Do not interpret provisional proposals as finalized requirements. Surface unresolved decisions when they materially affect the current task. Prefer narrow, reversible implementations until decisions are made.
- Do not select or change the framework, schema version, major dependencies, gameplay rules or project scope without user direction or explicit task authorization.
- Keep definition data and user progress independent. Never use XP as an automatic mastery level. No loss of XP or mastery due to inactivity.
- Preserve the actual DAG and hard/soft dependency semantics. Do not add a synthetic center to the domain graph. Do not allow soft prerequisites to block availability.
- Keep discovery, mastery, availability and graph layout separate. Full-map viewing must not grant progress.
- Use existing icons and manifest for the Computer Graphics fixture. Keep concept SVGs independent of frames, labels, glow and progress colors. Provide fallback artwork. Do not replace them with generated bitmap contact sheets.
- Keep work local-first, without backend/account requirements. Quest Board, Civilization, AI, sync, advanced layout and editor are deferred until explicitly requested.

## Implementation workflow

1. Identify the smallest requested implementation slice and read the related specifications.
2. Inspect existing files and current repository state before editing. Follow existing code and tooling conventions once established.
3. Make focused changes; avoid unrelated refactors, speculative abstractions and adding dependencies without a concrete reason.
4. Add or update tests for relevant domain, data, persistence or graph behavior. Use the actual 25-node fixture for smoke/integration tests; include invalid input examples for validation logic.
5. Run available checks and report exact outcomes. Distinguish tests run from tests not run. Never claim Android device testing, a successful build or an implementation that was not actually verified.
6. Summarize changed files, behavior, limitations and the next small task. Update documentation when decisions change; do not silently rewrite design history.

## Data and assets

- `skill_trees/computer_graphics_2d_to_3d.json`: unchanged source fixture, format 0.1. No `icon` or layout fields are required.
- `assets/icons/icon_manifest.json`: exact ID mapping for this fixture only.
- `assets/icons/graphics/`: 25 standalone transparent SVG sources.
- `previews/`: reference images, not runtime node artwork.

Keep original files intact unless the task specifically authorizes a change. Do not alter source fixture merely to simplify a parser or UI demo. Use stable IDs to link progress and preserve existing progress when changing definitions. No secret keys or personal information should be committed.

## Current implementation boundary

The next step is environment setup and explicit authorization of the first implementation task. No Flutter scaffold or build/test commands exist yet. After scaffolding, run `flutter analyze` and `flutter test` when available; verify platform launches separately. The proposed first code milestone is the narrow graph PoC in `docs/roadmap.md`, not the complete MVP.
