# Project roadmap

**Version:** 0.2 · Status at documentation handoff: pre-implementation. The PoC scope is a proposed working baseline awaiting separate confirmation.

## Completed design work

- [x] Select Android and the three-module product vision.
- [x] Draft Skill Tree mechanics and progression model.
- [x] Create the first 25-node Computer Graphics fixture (JSON v0.1).
- [x] Select radial layout, topic illustrations and Gradual Discovery.
- [x] Produce Scientific Constellations art guide.
- [x] Produce and accept minimalist SVG direction; 25 SVG files match the fixture.
- [x] Consolidate design documentation and assets for Codex.

- [x] Select Flutter and Dart.
- [x] Approve the seven technical decisions in `technical_design.md`.
- [x] Update the portable documentation package to v0.2.

These are design and asset milestones, not implemented application features.

## Stage 1 — Development environment

The technology selection and high-level architecture are complete. Configure Flutter SDK (including Dart), Android SDK, an editor and Android device/emulator. Windows native builds additionally require Visual Studio C++ desktop build tools. Use `flutter doctor -v` to identify missing components. Verify Flutter launch on the targets before claiming environment readiness. Git initialization is optional for unpacking; initialize it before code changes when the user is ready.

**Exit criterion:** toolchain verified and minimal Flutter application launches on the available target(s), with outstanding targets reported explicitly.

## Stage 2 — Graph proof of concept (v0.0.1)

Goal: see the real Computer Graphics graph on an Android device and interact with it.

Suggested incremental order:

1. Scaffold a minimal app and verify launch on emulator or device.
2. Load the bundled fixture, validate references and graph structure; show useful errors.
3. Compute deterministic radial positions from the actual DAG; render all 25 nodes and 44 edges in full-map mode. Show the synthetic visual center separately.
4. Integrate the supplied SVG library and fallback symbols; apply a minimal theme.
5. Implement pan, pinch zoom, fit and node selection; display real node details and prerequisite information.
6. Allow manual mastery edits and save/restore progress locally. Show updated status and edge satisfaction without moving the graph.
7. Verify readability, interaction and persistence on a physical phone; adjust layout before expanding scope.

**Acceptance:** actual fixture renders, no fabricated dependencies; all 25 icons resolve; all nodes selectable with readable details; view navigable; mastery changes persist after restart; validation catches invalid data. Full-map-only PoC is intentional: no need to implement XP, challenges or discovery yet. Android/device testing remains outstanding until actually performed.

## Stage 3 — Skill Tree MVP (v0.1)

After PoC feedback:

- My Skill Trees and user import flow; clear validation errors and safe reimport behavior.
- Skill and project detail views, mastery and target progress.
- Learning sessions, provisional Skill XP, history sufficient to verify records.
- Mastery challenges, project checklists, durable criteria and completion state.
- Gradual Discovery with full-map toggle, once exact rules are agreed.
- Accessible navigation; basic list view if practical; essential settings and error handling.
- Local persistence, reliable restore, testing and a usable installation/build workflow. Export/backup is a desired capability; define its contract before implementing it.

**Acceptance:** use the app to learn actual graphics topics, log sessions, complete a challenge and a project, inspect dependencies, return after inactivity with progress intact. No account, server or mandatory reminders. Agree any narrower MVP cut based on PoC results rather than silently dropping functionality.

## Stage 4 — Playtesting and iteration

Use the app in ordinary learning for a short trial. Observe time/effort to record sessions, clarity of graph and mastery states, satisfaction from unlocking, and whether the system encourages learning without turning into administrative work. Fix friction before adding features. Consider semantic zoom, search, editor, import/export refinements, learning paths, review prompts, synergies and more artwork only when useful.

## Stage 5 — Quest Board

Design contracts, optional daily tasks, larger questlines and activity rewards. Integrate with learning sessions without double-counting effort. Exact rules and UI are not specified yet.

## Stage 6 — Civilization

Design resources, buildings, exploration and progression; determine how real activities and demonstrated skills influence the world. Avoid inactivity penalties and unnecessary economy complexity. This is future work, not a requirement for the initial architecture beyond avoiding gratuitous coupling.

## Immediate next action

Configure the Flutter and Android SDKs on the user’s computer. Review the proposed PoC and Codex workflow, then authorize the first task from `implementation_plan.md`. Do not start production implementation of all modules at once.
