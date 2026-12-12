# Proposed implementation plan

**Version:** 0.2 · Status: working baseline, not separately approved.

Goal: Graph PoC v0.0.1. Use the bundled Computer Graphics fixture, not a hard-coded demo. Work in small, reviewable tasks. Suggested collaboration: supervised Codex; user reviews each slice before the next task. No authorization for autonomous full-project implementation is implied.

| Task | Deliverable | Acceptance |
|---|---|---|
| 0. Environment | Verified toolchain, minimal Flutter scaffold | `flutter doctor -v` diagnostics reported; launch on available Android/Windows targets; existing docs/assets preserved |
| 1. Domain & loader | Immutable pure Dart models, parsing, validation, graph indexes | Actual fixture loads; invalid inputs rejected; 25 nodes/44 edges, 4 groups verified |
| 2. Layout | Deterministic radial layered DAG geometry | Hard depth correct, finite positions, spacing/overlap checks, stable output; test fixture and synthetic edge cases |
| 3. Rendering | Hybrid Canvas + node widgets | All actual nodes and edges render; hard/soft styles distinct; center decorative only |
| 4. Interaction | Pan, zoom, fit/reset, selection, details | Touch and mouse interactions tested where available; correct selected node; no layout reflow |
| 5. Artwork & theme | Existing manifest and SVGs, fallback symbols | All 25 assets resolve; missing asset fallback; state styling separate from artwork |
| 6. Progress & storage | Manual mastery editing, requirement status, JSON repository | Levels 0–5 validated; soft requirements never gate; save/reload works; failure does not erase existing progress |
| 7. Review | Real-device PoC and feedback | Readability, gestures and restart persistence checked; report exact tested platforms and remaining limitations |

## Proposed PoC scope

Full bundled map, automatic layout, real edges and SVGs, pan/zoom, selection and details, manual competency mastery edits, durable local JSON. Project nodes can be inspected but do not have mastery. No XP awards, learning sessions, challenge/checklist workflows, discovery implementation, external tree picker, editor, SQLite migration, Quest Board, Civilization, accounts or synchronization yet.

For mastery edits with unmet prerequisites, the proposed non-destructive baseline is to preserve self-reported competency while showing unmet formal requirements separately; confirm before implementing strict gating. Do not fabricate XP or sessions. See `skill_tree.md`.

## Workflow and checks

Read `AGENTS.md` and relevant docs. Inspect existing files before scaffolding; do not overwrite design documents. Generate the Flutter scaffold only after the user authorizes the task. After each implementation slice, format, analyze, run applicable tests and report exact outcomes. Do not claim a build or device test not performed. Keep source fixture and artwork unchanged. If a decision materially affects a later feature, ask or document a reversible proposed baseline rather than silently extending scope.

No code or environment configuration is included as completed work in v0.2.
