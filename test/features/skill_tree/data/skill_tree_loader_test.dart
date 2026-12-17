import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:skill_tree/features/skill_tree/data/skill_tree_loader.dart';
import 'package:skill_tree/features/skill_tree/domain/skill_tree_definition.dart';

typedef Json = Map<String, dynamic>;

Json competency(String id) => {
  'id': id,
  'name': id,
  'group': 'g',
  'type': 'skill',
  'difficulty': 5,
  'description': 'Practice $id',
  'prerequisites': [],
  'target_mastery': 2,
  'mastery_challenge': <String, dynamic>{
    'target_level': 2,
    'criteria': ['Demonstrate $id'],
  },
};

Json prerequisite(String id, String kind) => {
  'node_id': id,
  'min_mastery': 2,
  'kind': kind,
};

void main() {
  late Json tree;
  late Json source;
  late Json dependent;
  late Json edge;

  setUp(() {
    source = competency('start');
    edge = prerequisite('start', 'soft');
    dependent = competency('finish');
    dependent['prerequisites'] = [edge];
    tree = {
      'format_version': '0.1',
      'tree_id': 'example',
      'name': 'Example',
      'description': 'Two skills',
      'language': 'en',
      'mastery_scale': <String, dynamic>{
        for (var i = 0; i <= 5; i++) '$i': 'Level $i',
      },
      'progress_defaults': <String, dynamic>{
        'mastery': 1,
        'xp': 12,
        'project_completed': true,
      },
      'groups': [
        {'id': 'g', 'name': 'Basics'},
      ],
      'nodes': [dependent, source],
    };
  });

  SkillTreeDefinition load() => loadSkillTree(jsonEncode(tree));

  void rejects(String detail) {
    expect(
      load,
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          contains(detail),
        ),
      ),
    );
  }

  test(
    'resolves forward references and counts soft edges for structural roots',
    () {
      final definition = load();
      expect(definition.treeId, 'example');
      expect(definition.progressDefaults, (
        mastery: 1,
        xp: 12,
        projectCompleted: true,
      ));
      final graph = definition.graph;
      expect(graph.roots.single.id, 'start');
      expect(graph.dependentsById['start']!.single.node.id, 'finish');
      expect(graph.warnings, isEmpty);
    },
  );

  test(
    'a threshold above the target produces a warning and preserves the edge',
    () {
      edge['min_mastery'] = 5;
      final graph = load().graph;
      expect(
        graph.warnings.single,
        allOf(contains('start'), contains('finish')),
      );
      expect(graph.dependentsById['start']!.single.requirement.minMastery, 5);
    },
  );

  test('rejects malformed JSON', () {
    expect(() => loadSkillTree('{"nodes":'), throwsFormatException);
  });

  test('rejects a non-object root', () {
    expect(() => loadSkillTree('[]'), throwsFormatException);
  });

  test('rejects unsupported versions', () {
    tree['format_version'] = '0.2';
    rejects('format_version');
  });

  group('unexpected fields', () {
    test('root definition', () {
      tree['extra'] = null;
      rejects(r'$.extra: unexpected field.');
    });

    test('group', () {
      tree['groups'][0]['color'] = 'blue';
      rejects(r'$.groups[0].color: unexpected field.');
    });

    for (final type in ['knowledge', 'skill']) {
      test('$type node with a misspelled additional field', () {
        source['type'] = type;
        source['dificulty'] = 4;
        rejects(r'$.nodes[1].dificulty: unexpected field.');
      });
    }

    test('project node', () {
      dependent
        ..remove('target_mastery')
        ..remove('mastery_challenge')
        ..['type'] = 'project'
        ..['completion_criteria'] = ['Complete it']
        ..['reward'] = 10;
      rejects(r'$.nodes[0].reward: unexpected field.');
    });

    test('prerequisite', () {
      edge['optional'] = true;
      rejects(r'$.nodes[0].prerequisites[0].optional: unexpected field.');
    });

    test('mastery challenge', () {
      source['mastery_challenge']['extra'] = true;
      rejects(r'$.nodes[1].mastery_challenge.extra: unexpected field.');
    });

    test('progress defaults', () {
      tree['progress_defaults']['level'] = 0;
      rejects(r'$.progress_defaults.level: unexpected field.');
    });

    test('mastery scale', () {
      tree['mastery_scale']['01'] = 'One';
      rejects(r'$.mastery_scale.01: unexpected field.');
    });
  });

  test('requires top-level properties', () {
    tree.remove('nodes');
    rejects('nodes');
  });

  test('requires nested fields and reports the array index', () {
    edge.remove('node_id');
    rejects('nodes[0].prerequisites[0].node_id');
  });

  test('rejects malformed nodes and dependencies without skipping them', () {
    tree['nodes'] = [source, null];
    rejects('nodes[1]');
    tree['nodes'] = [source, dependent];
    dependent['prerequisites'] = [edge, 'invalid'];
    rejects('nodes[1].prerequisites[1]');
  });

  test('rejects unsupported node and dependency types', () {
    source['type'] = 'milestone';
    rejects('nodes[1].type');
    source['type'] = 'knowledge';
    edge['kind'] = 'optional';
    rejects('prerequisites[0].kind');
  });

  test('rejects blank identifiers', () {
    source['id'] = ' ';
    rejects('nodes[1].id');
  });

  test('rejects duplicate node IDs', () {
    dependent['id'] = 'start';
    rejects('Duplicate node id "start"');
  });

  test('rejects duplicate group IDs', () {
    tree['groups'].add({'id': 'g', 'name': 'Other'});
    rejects('Duplicate group id "g"');
  });

  for (final (description, kind, mastery) in [
    ('identical', 'soft', 2),
    ('different kind', 'hard', 2),
    ('different minimum mastery', 'soft', 3),
  ]) {
    test('rejects duplicate prerequisites ($description)', () {
      final duplicate = prerequisite('start', kind)..['min_mastery'] = mastery;
      dependent['prerequisites'] = [edge, duplicate];
      rejects('Node "finish", prerequisite "start": duplicate dependency.');
    });
  }

  test('different nodes can share a prerequisite', () {
    final other = competency('other')
      ..['prerequisites'] = [prerequisite('start', 'soft')];
    tree['nodes'].add(other);
    final dependents = load().graph.dependentsById['start']!;
    expect(
      dependents.map((e) => e.node.id),
      unorderedEquals(['finish', 'other']),
    );
  });

  test('rejects unknown groups', () {
    source['group'] = 'missing';
    rejects('unknown group "missing"');
  });

  test('rejects unknown prerequisites even on soft edges', () {
    edge['node_id'] = 'missing';
    rejects('prerequisite "missing"');
  });

  test('rejects self-dependencies', () {
    edge['node_id'] = 'finish';
    rejects('self-dependency');
  });

  for (final (forward, back) in [
    ('hard', 'hard'),
    ('soft', 'hard'),
    ('soft', 'soft'),
  ]) {
    test('rejects a disconnected $forward/$back cycle', () {
      tree['nodes'].add(competency('isolated'));
      edge['kind'] = forward;
      source['prerequisites'] = [prerequisite('finish', back)];
      rejects('Dependency cycle');
    });
  }

  test('rejects project prerequisites', () {
    source
      ..remove('target_mastery')
      ..remove('mastery_challenge')
      ..['type'] = 'project'
      ..['completion_criteria'] = ['Complete it'];
    rejects('mastery of a project');
  });

  test('rejects project fields on a competency', () {
    source['completion_criteria'] = ['Complete it'];
    rejects('completion_criteria');
  });

  test('rejects mastery fields on projects and requires their checklist', () {
    dependent['type'] = 'project';
    rejects('target_mastery');
    dependent.remove('target_mastery');
    rejects('mastery_challenge');
    dependent.remove('mastery_challenge');
    rejects('completion_criteria');
    dependent['completion_criteria'] = [false];
    rejects('completion_criteria[0]');
  });

  test('requires a challenge with valid criteria', () {
    source['mastery_challenge']['criteria'] = [''];
    rejects('mastery_challenge.criteria[0]');
    source.remove('mastery_challenge');
    rejects('mastery_challenge');
  });

  test('validates mastery scale keys and labels', () {
    tree['mastery_scale'].remove('4');
    rejects('mastery_scale.4');
    tree['mastery_scale']['4'] = 4;
    rejects('mastery_scale.4');
    tree['mastery_scale']['4'] = 'Four';
    tree['mastery_scale']['6'] = 'Six';
    rejects('mastery_scale');
  });

  test('requires typed defaults', () {
    tree['progress_defaults']['project_completed'] = 'true';
    rejects('project_completed');
    tree['progress_defaults']['xp'] = -1;
    rejects('xp');
  });

  test('requires integer difficulty from 1 to 5', () {
    for (final value in [0, 6, 2.5, '2', null]) {
      dependent['difficulty'] = value;
      rejects('difficulty');
    }
  });

  test('requires integer mastery values from 0 to 5 in all contexts', () {
    for (final (Json object, String field) in [
      (edge, 'min_mastery'),
      (source, 'target_mastery'),
      (source['mastery_challenge'] as Json, 'target_level'),
      (tree['progress_defaults'] as Json, 'mastery'),
    ]) {
      final original = object[field];
      for (final value in [-1, 6, 1.5, '2', null]) {
        object[field] = value;
        rejects(field);
      }
      object[field] = original;
    }
  });
}
