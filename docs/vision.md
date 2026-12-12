# Product vision

**Version:** 0.2 · Working design baseline; platform direction updated

## Purpose

Build a personal cross-platform application (Android first, Windows as an additional development target) that makes real-world development feel like exploring a game world. It should remain useful when novelty fades: the game should reflect meaningful learning, activities and accomplishments rather than merely accumulating abstract points.

The initial audience is the creator, using the app for personal learning. The initial test subject is computer graphics with C++ and SDL3; this is educational content, not a requirement to build the Android app in C++.

## Product pillars

| Module | Role | Status |
|---|---|---|
| Skill Tree | Map knowledge and abilities, plan learning, record effort and demonstrate competence | Selected; first module |
| Quest Board | Choose daily tasks, contracts, challenges and multi-step projects | Selected; conceptual only |
| Civilization | Convert real activity and accomplishments into resources and the growth of a virtual world | Selected; conceptual only |

Long-term relationship: real activities may originate in the Quest Board, contribute to skill progress, and produce resources for Civilization. Skill milestones may open new quests or unlock buildings. The exact economy, reward conversion and progression rules are deferred.

## Design principles

- Reward effort separately from actual competence.
- Preserve earned progress through periods of inactivity; do not impose decaying cities, lost XP or mandatory streaks.
- Encourage autonomy: users choose what to study, how deeply, and when to return.
- Make dependencies useful for planning, not barriers to accessing knowledge or recording learning.
- Keep routine interaction lightweight; managing the app must not become another major task.
- Favor meaningful unlocks and visible growth over indefinitely increasing numbers.
- Provide both exploration and a full view for deliberate planning.
- Keep personal progress local in the initial release; no account or backend required.

## Scope and non-goals

The first playable release is a standalone Skill Tree module, not a complete productivity suite or city-building game. Do not introduce global player levels, competitive rankings, mandatory reminders, monetization, cloud sync or AI integration into the first version. Rest and basic needs are not rewards that must be earned.

## Success criteria

The creator can import the Computer Graphics tree, understand the available paths, resume learning quickly, record progress, and return later without losing data. The graph feels like a game interface while remaining a useful map of real abilities. Actual use should drive later refinement.

## Open decisions

Product name, long-term audience, economy, quest mechanics, city representation, and whether later versions support synchronization or external services.
