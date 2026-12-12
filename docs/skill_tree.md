# Skill Tree — game design

**Version:** 0.2 · Working baseline; gameplay unchanged, scope clarified. Exact balance and discovery thresholds remain open.

## 1. Structure

A Skill Tree is a directed acyclic graph (DAG), not a strict rooted tree. Nodes belong to named groups; dependencies can cross group boundaries. Multiple root nodes are supported. The radial center is a visual emblem, not a real node. Cross-tree dependencies are deferred.

| Node type | Meaning | Progress |
|---|---|---|
| Knowledge | Theoretical concept | Mastery 0–5 |
| Skill | Practical capability | Mastery 0–5 |
| Project | Concrete work combining skills | Completion checklist and completed flag |
| Milestone | Significant achievement | Binary completion (future type; absent in current JSON) |

Difficulty (1–5) describes the topic, not the user's level. Groups are organizational, not unlock gates.

## 2. Two independent progression systems

**Skill XP** records effort; **Mastery Level** records competence. XP must never automatically increase mastery or be required to take a mastery challenge. XP is retained during inactivity. Mastery is not automatically reduced because a skill has not been practiced recently. Manual correction is allowed.

| Level | Name | Meaning |
|---:|---|---|
| 0 | Unknown | Not familiar with the topic |
| 1 | Familiarity | Recognize the concept and its purpose |
| 2 | Understanding | Explain the concept in one's own words |
| 3 | Application | Independently apply it to a typical problem |
| 4 | Proficiency | Solve more complex or unfamiliar problems |
| 5 | Mastery | Deep understanding and extensive experience |

Target Level is a personal goal, not a universal obligation. Reaching level III can be sufficient. The tree provides a default target; a future user override is stored separately from the definition. Target achieved means actual mastery is at least the effective target. A target change does not itself increase mastery. No XP cap or XP threshold for mastery is specified.

## 3. Learning sessions

The user may log spontaneous learning or practice without first creating a quest. The session includes primary skill, activity type, optional duration and optional notes; recording timestamp is useful for history. Multi-skill allocation is a working proposal: distribute the session's total XP, never multiply it merely by attaching more nodes. Single-skill sessions are sufficient for the initial MVP implementation slice. Learning sessions are outside the proposed graph PoC.

Illustrative XP values (not final balance): Review 5, Study 10, Exercise 15, Practice 25, Challenge 40. Earlier design discussions also mentioned a 100 XP project reward. Keep reward values centralized and provisional; avoid double counting project completion and learning sessions. Duration need not determine XP. The initial release is not an economy simulator.

## 4. Mastery challenges and projects

A mastery challenge contains a target level and a checklist of observable criteria. The initial JSON has one challenge per knowledge/skill node, targeting its default target level. The user self-verifies each criterion; completing the checklist and explicitly confirming awards the challenge's level (never lowers a higher existing level). There is no automated assessment or AI validation requirement. Manual mastery changes support recognition of previously acquired skills.

Projects use their own completion checklist and a completion flag rather than mastery. The current fixture has three projects: Bouncing Balls, Wireframe Renderer and 3D Software Renderer. Project completion must not silently award mastery to related skills. Future designs may define explicit evidence links or rewards.

Persist checklist state separately from the static tree. Stable criterion IDs are not present in v0.1; indices are usable for the fixed fixture only. Editing or reordering criteria requires an explicit migration policy before general tree updates are supported.

## 5. Dependencies

Each current prerequisite references another node, has a kind (`hard` or `soft`), and a minimum mastery level. All hard prerequisites must be satisfied for formal availability. Soft requirements are recommendations, never gates. A satisfied edge is visually brighter. A locked skill remains inspectable in full-map mode and learning may still be logged; the graph is a guide, not a restriction on studying. Current design discussions did not finalize whether a manual or challenge-based mastery increase with unmet hard prerequisites should be disallowed. Proposed baseline: preserve self-reported mastery, show unmet prerequisites separately, and do not award an unlock based on unmet requirements. Confirm before implementing strict gating.

Current prerequisite format only supports mastery-based references; project-completion prerequisites are deferred. Do not invent `min_mastery` semantics for projects.

## 6. Discovery and visual progression

**Selected:** Gradual Discovery, with a full-map toggle. Discovery visibility and mastery/availability are independent. Hidden nodes have no visible representation; unknown nodes show an anonymous question mark; discovered nodes reveal their name and artwork, and can be locked or available. Full-map mode reveals structure without granting progress or permanent discovery.

Exact reveal thresholds are open. Proposed test rule for later implementation: show hard roots as discovered, expose direct hard successors as unknown, reveal a successor once any of its hard prerequisites is satisfied, and retain discovery thereafter. Formal availability still requires all hard prerequisites. This is a candidate rule, not approved gameplay. Soft edges do not control discovery in this candidate. PoC may display the full graph first.

Working presentation: Locked, Available, In Progress, Target Reached, Mastered; undiscovered placeholders are a visibility state. A completed project is not automatically equivalent to mastery V. If progress and unmet prerequisites coexist, display both; precedence of status styling remains to be finalized.

## 7. Core loop

Choose a skill → learn or practice → log activity → receive XP → optionally self-verify a challenge → update mastery → inspect newly available paths. Challenges are optional events, not required after every session.

## 8. Future features

Learning paths toward a chosen goal, skill reviews without punishment, synergies, notes/resources, custom challenges, editor, cross-tree links, discovery rewards, integration with quests and civilization. Exact currencies, rewards and notifications are deferred.
