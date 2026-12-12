# Skill Tree — UI/UX design

**Version:** 0.2 · Android-first, Windows development target · Working baseline

## Direction

**Selected:** radial layout, topic-specific node illustrations, Gradual Discovery with full-map viewing, and the minimalist SVG direction. Use the existing Scientific Constellations art guide and accepted icon library. The proposed dark-first theme and English UI are working baselines, not hard-coded localization restrictions; the fixture contains Polish descriptions and challenges.

For the proposed PoC, show the full map with no discovery rules. Use the approved radial layered DAG and hybrid rendering strategy. Android uses touch gestures and a proposed bottom sheet; Windows supports mouse navigation and may use a side panel later. Adaptive details are not yet finalized.

## Screen map

| Screen | Purpose | Scope |
|---|---|---|
| My Skill Trees | Browse imported trees, import a file, resume recent learning | MVP |
| Tree View | Explore graph, zoom/pan, select nodes, see statuses | PoC and MVP |
| Skill Details | Inspect selected skill and edit progress | PoC and MVP |
| Project Details | Inspect project requirements and completion checklist | MVP |
| Log Learning Session | Record an activity quickly | MVP |
| Mastery Challenge | Self-verify criteria and confirm level | MVP |

Future top-level tabs: Skill Trees, Quests, World. Do not display empty tabs in the first release. Use native back navigation; returning from details should retain graph position and selection where practical.

## Home

Show tree name, optional subtitle/group information and progress toward skill targets (number of applicable knowledge/skill targets reached, not percent of all human knowledge). Projects have a separate count. Provide a clear import action and empty state. A Continue Learning shortcut to the most recent skill is a proposed convenience; hide it when no learning history exists. Do not fabricate progress from the source JSON.

## Graph

The visual root represents the tree. Place nodes in radial layers generally based on hard-dependency depth, with angular sectors informed by group membership. Preserve actual edges; prioritize label and node readability over symmetry. Do not redraw relationships as a simplified tree. Soft edges dashed, hard edges solid, satisfied edges brighter. Keep labels upright. Show the real semantic structure even if not perfectly symmetric.

- Drag to pan; pinch to zoom; tap a node to select it; fit-to-view control.
- A quick preview (proposed bottom sheet) keeps the graph visible; expand it for complete information. Provide a clear dismissal action. Avoid accidental taps during panning.
- Each node has a topic icon, label, and state indication. Projects are visually larger, not gold solely because of type. Status is not conveyed by color alone.
- Gradual Discovery hides content or uses anonymous placeholders; full-map viewing is a toggle. Search and accessibility must not unintentionally leak hidden concepts in discovery mode; behavior to be finalized when discovery is implemented.
- Keep backgrounds subtle and motion restrained. Fit-to-view may use simplified labels where necessary. Full semantic zoom and advanced layout controls are deferred.
- A searchable list is a practical alternative and accessibility fallback; proposed for MVP if feasible, otherwise immediately after it. Do not treat it as a replacement for the graph PoC.

## Skill details

Show name, artwork, type, description, difficulty, actual mastery, target mastery, XP and prerequisite satisfaction. Display the mastery challenge and its progress. Provide actions to record learning and manually update mastery; target editing is an MVP proposal. Show status and unmet requirements independently. For project nodes replace mastery displays with completion criteria and project completion status.

## Log Learning Session

Preselect the currently viewed node. Use compact activity-type controls and optional duration/notes. Show the provisional XP award before saving. Save once, acknowledge success, return to the originating context; handle failures without losing input. Recent activity defaults are a convenience, not a requirement for PoC. No timer or background tracking in first release.

## Mastery challenge

Present checklist, target level and explicit confirmation. Disable confirmation while criteria are incomplete. After successful save, update the graph. Use a short restrained celebration (art guide suggests 0.5–1.5 s), respect reduced motion, and do not block navigation. Only highlight actually newly available nodes. Do not promise future resource rewards that are not implemented.

## Import, errors and accessibility

Use the platform file picker when implementing user import; bundled fixture is enough for the first smoke test. Explain unsupported format, malformed file and invalid dependencies in plain language. Failed import must not replace a valid tree or reset progress. Reimport of an existing tree must not silently overwrite progress; until migrations exist, reject conflicting definitions with a clear message. Provide usable touch targets, text contrast, non-color status cues, font scaling and screen-reader labels; support a list fallback for navigating large graphs. Test on a real phone before declaring UI complete.

## Open decisions

Final layout tuning and label collision strategy, exact discovery thresholds, landscape support, search/filter scope, final typography, default theme settings, and precise accessibility implementation. The art guide provides visual tokens; the current SVG manifest is authoritative for asset paths.
