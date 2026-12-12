# Personal Development Game — project starter

**Status:** design baseline v0.2 (2026-12-05); pre-implementation. **Platforms:** Android primary, Windows development target. **Stack:** Flutter + Dart. The product name has not been chosen. Scientific Constellations is the art direction, not the product name.

This repository starter consolidates the design discussions and includes the actual first skill tree and its 25 vector illustrations. The stack and seven architecture decisions are approved; Flutter source code and SDK setup are not yet present. This portable package does not require an existing Git repository.

## Start here

| File | Purpose |
|---|---|
| [docs/vision.md](docs/vision.md) | Product goals, principles, three-module vision |
| [docs/skill_tree.md](docs/skill_tree.md) | Gameplay rules and progression |
| [docs/ui_ux_design.md](docs/ui_ux_design.md) | Interaction and screen design |
| [docs/art_style_guide.md](docs/art_style_guide.md) | Visual specification with current integration status |
| [docs/technical_design.md](docs/technical_design.md) | Approved architecture, implementation baseline and current data contract |
| [docs/technology_stack.md](docs/technology_stack.md) | Selected stack and proposed dependencies |
| [docs/implementation_plan.md](docs/implementation_plan.md) | Proposed small implementation tasks and acceptance criteria |
| [docs/codex_bootstrap_prompt.md](docs/codex_bootstrap_prompt.md) | Proposed first Codex task |
| [docs/changelog.md](docs/changelog.md) | Documentation changes and decision status |
| [docs/roadmap.md](docs/roadmap.md) | Sequence, scope and acceptance criteria |
| [AGENTS.md](AGENTS.md) | Instructions for Codex and other coding agents |
| [skill_trees/computer_graphics_2d_to_3d.json](skill_trees/computer_graphics_2d_to_3d.json) | Actual v0.1 test fixture |
| [assets/icons/README.md](assets/icons/README.md) | SVG library and integration notes |
| [assets/icons/icon_manifest.json](assets/icons/icon_manifest.json) | Node ID to logical artwork ID mapping |
| [previews/computer_graphics_icons_preview.png](previews/computer_graphics_icons_preview.png) | Artwork overview |
| [previews/computer_graphics_icons_small_scale.png](previews/computer_graphics_icons_small_scale.png) | Small-size artwork preview |

## Decision status convention

- **Selected:** explicitly chosen or accepted by the user.
- **Working baseline:** design proposal carried forward for the first prototype; subject to revision.
- **Open:** not decided; do not silently turn it into a requirement.
- **Deferred:** intentionally excluded from the current implementation scope.

The art guide’s proposed reference-pack stage has since been superseded by the completed, accepted 25-icon SVG library. The source JSON and artwork are unchanged. Where the art guide has historical example filenames, the actual manifest and filenames take precedence for integration. See the roadmap for the current stage.

## Next step

Extract this archive into a writable local folder. Open the extracted project root in your editor. Configure Flutter SDK and Android SDK, then review the proposed PoC scope and first Codex task. Git can be initialized locally later; no remote repository is required. Do not build the full game yet.
