import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skill_tree/main.dart';

void main() {
  testWidgets('shows the Skill Tree placeholder', (tester) async {
    await tester.pumpWidget(const MainApp());
    expect(find.text('Skill Tree'), findsOneWidget);
  });

  test('bundles the graphics fixture and all mapped SVGs', () async {
    final tree = jsonDecode(
      await rootBundle.loadString(
        'skill_trees/computer_graphics_2d_to_3d.json',
      ),
    ) as Map<String, dynamic>;
    final icons = jsonDecode(
      await rootBundle.loadString('assets/icons/icon_manifest.json'),
    ) as Map<String, dynamic>;
    final nodes = tree['nodes'] as List<dynamic>;

    expect(nodes, hasLength(25));
    expect(icons.keys, unorderedEquals(nodes.map((node) => node['id'])));
    expect(icons.values.toSet(), hasLength(25));
    for (final icon in icons.values) {
      final svg = await rootBundle.loadString('assets/icons/$icon.svg');
      expect(svg, contains('<svg'), reason: '$icon should be an SVG');
    }
  });
}
