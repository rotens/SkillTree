import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skill_tree/features/skill_tree/data/skill_tree_loader.dart';
import 'package:skill_tree/features/skill_tree/domain/skill_tree_definition.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SkillTreeDefinition tree;
  late SkillTreeGraph graph;

  setUpAll(() async {
    tree = loadSkillTree(
      await rootBundle.loadString(
        'skill_trees/computer_graphics_2d_to_3d.json',
      ),
    );
    graph = tree.graph;
  });

  test('preserves tree metadata, scale, defaults and groups', () {
    expect(tree.formatVersion, '0.1');
    expect(tree.treeId, 'computer_graphics_2d_to_3d');
    expect(tree.name, 'Computer Graphics: From 2D to 3D');
    expect(tree.description, contains('ścieżka nauki'));
    expect(tree.language, 'pl');
    expect(tree.masteryScale[3], 'Application');
    expect(tree.progressDefaults, (mastery: 0, xp: 0, projectCompleted: false));
    expect(graph.groupsById, hasLength(4));
    expect(graph.groupsById['math']?.name, 'Mathematical Foundations');
  });

  test('preserves competencies, challenges and projects', () {
    final nodes = graph.nodesById.values;
    final competencies = nodes.whereType<CompetencyNode>();
    expect(nodes, hasLength(25));
    expect(
      competencies.where((n) => n.kind == CompetencyKind.knowledge),
      hasLength(7),
    );
    expect(
      competencies.where((n) => n.kind == CompetencyKind.skill),
      hasLength(15),
    );
    expect(nodes.whereType<ProjectNode>(), hasLength(3));

    final node = graph.nodesById['coordinates'] as CompetencyNode;
    expect(node.name, 'Coordinate Systems');
    expect(node.groupId, '2d');
    expect(node.difficulty, 1);
    expect(node.description, startsWith('Współrzędne'));
    expect(node.targetMastery, 2);
    expect(node.masteryChallenge.targetLevel, 2);
    expect(node.masteryChallenge.criteria, hasLength(2));
    final project = graph.nodesById['bouncing_balls'] as ProjectNode;
    expect(
      project.completionCriteria.last,
      'Sprawdź działanie przy różnych FPS.',
    );
  });

  test('indexes every hard and soft edge in both directions', () {
    expect(
      graph.roots.map((n) => n.id),
      unorderedEquals(['coordinates', 'vectors_2d', 'game_loop', 'matrices']),
    );
    final edges = graph.nodesById.values.expand((n) => n.prerequisites);
    expect(edges, hasLength(44));
    expect(edges.where((e) => e.kind == DependencyKind.hard), hasLength(38));
    expect(edges.where((e) => e.kind == DependencyKind.soft), hasLength(6));
    expect(graph.dependentsById.values.expand((list) => list), hasLength(44));
    for (final node in graph.nodesById.values) {
      for (final edge in node.prerequisites) {
        expect(
          graph.dependentsById[edge.nodeId],
          contains((node: node, requirement: edge)),
        );
      }
    }
    expect(
      graph.nodesById['input']!.prerequisites,
      unorderedEquals([
        (nodeId: 'game_loop', kind: DependencyKind.hard, minMastery: 2),
        (nodeId: 'sdl_drawing', kind: DependencyKind.soft, minMastery: 3),
      ]),
    );
    expect(
      graph.dependentsById['sdl_drawing']!.map((e) => e.node.id),
      unorderedEquals(['movement', 'input', 'bouncing_balls', 'wireframe']),
    );
    expect(graph.dependentsById['software_renderer'], isEmpty);
    expect(graph.warnings, isEmpty);
  });

  test('definition and nested graph collections cannot be modified', () {
    final node = graph.nodesById['input'] as CompetencyNode;
    final project = graph.nodesById['wireframe'] as ProjectNode;
    expect(tree.masteryScale.clear, throwsUnsupportedError);
    expect(graph.groupsById.clear, throwsUnsupportedError);
    expect(graph.nodesById.clear, throwsUnsupportedError);
    expect(graph.roots.clear, throwsUnsupportedError);
    expect(graph.dependentsById.clear, throwsUnsupportedError);
    expect(graph.dependentsById['sdl_drawing']!.clear, throwsUnsupportedError);
    expect(node.prerequisites.clear, throwsUnsupportedError);
    expect(node.masteryChallenge.criteria.clear, throwsUnsupportedError);
    expect(project.completionCriteria.clear, throwsUnsupportedError);
  });
}
