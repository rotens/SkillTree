# Scientific Constellations — Computer Graphics icon pack v0.1

25 standalone SVG illustrations, one per node in `computer_graphics_2d_to_3d.json` (format 0.1). Filenames match node IDs exactly. The source tree JSON is unchanged.

## Integration

Copy `assets/icons/graphics/` into the repository's logical asset directory. `icon_manifest.json` maps node IDs to logical asset IDs (without `.svg`). For the current tree, resolve `graphics/<node_id>` or use this manifest; an explicit optional `icon` field may be added when the schema is revised. Keep a generic fallback for absent assets.

Every SVG uses a transparent 64×64 viewBox, rounded line caps and joins, one neutral foreground color (#DCE6F4) and opacity for supporting details and flat fills. No node frames, labels, state colors, gradients, fonts, or external dependencies. Tint or alpha-modulate the rendered artwork at runtime as appropriate; Flutter is selected and `flutter_svg` is the proposed rendering package. Runtime SVG compatibility must still be verified. Preview frames are illustrative only and are not baked into the assets. The icons were authored as vector geometry, not converted from the earlier generated PNG boards.

## Validation

All 25 IDs matched the input JSON one-to-one. All SVGs were parsed and rendered using CairoSVG at 24, 48, 96, 144 and 256 px; transparent corners and nonempty artwork verified. Android integration and on-device accessibility remain to be tested.
