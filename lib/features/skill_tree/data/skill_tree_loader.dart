import 'dart:convert';

import '../domain/skill_tree_definition.dart';

/// Decodes a complete v0.1 definition or throws [FormatException].
/// The caller supplies text so loading is independent of files and asset bundles.
SkillTreeDefinition loadSkillTree(String source) {
  final tree = _Object(jsonDecode(source), r'$');
  final version = tree.read<String>('format_version');
  if (version != '0.1') {
    throw FormatException(
      'Unsupported format_version "$version". Expected "0.1".',
    );
  }

  tree.checkFields(const {
    'format_version',
    'tree_id',
    'name',
    'description',
    'language',
    'groups',
    'mastery_scale',
    'progress_defaults',
    'nodes',
  });
  final scale = tree.object('mastery_scale');
  scale.checkFields(const {'0', '1', '2', '3', '4', '5'});
  final labels = {for (var i = 0; i <= 5; i++) i: scale.text('$i')};
  final defaults = tree.object('progress_defaults');
  defaults.checkFields(const {'mastery', 'xp', 'project_completed'});
  return SkillTreeDefinition(
    formatVersion: version,
    treeId: tree.text('tree_id'),
    name: tree.text('name'),
    description: tree.read<String>('description'),
    language: tree.text('language'),
    masteryScale: labels,
    progressDefaults: (
      mastery: defaults.mastery('mastery'),
      xp: defaults.integer('xp', min: 0),
      projectCompleted: defaults.read<bool>('project_completed'),
    ),
    groups: tree.objects('groups').map(_group),
    nodes: tree.objects('nodes').map(_node),
  );
}

SkillGroup _group(_Object group) {
  group.checkFields(const {'id', 'name'});
  return (id: group.text('id'), name: group.text('name'));
}

SkillTreeNode _node(_Object node) {
  const commonFields = {
    'id',
    'name',
    'group',
    'type',
    'description',
    'difficulty',
    'prerequisites',
  };
  final type = node.text('type');
  node.checkFields(
    type == 'project'
        ? const {...commonFields, 'completion_criteria'}
        : const {...commonFields, 'target_mastery', 'mastery_challenge'},
  );
  final id = node.text('id');
  final name = node.text('name');
  final groupId = node.text('group');
  final description = node.read<String>('description');
  final difficulty = node.integer('difficulty', min: 1, max: 5);
  final prerequisites = node.objects('prerequisites').map(_prerequisite);
  if (type == 'project') {
    return ProjectNode(
      id: id,
      name: name,
      groupId: groupId,
      difficulty: difficulty,
      description: description,
      prerequisites: prerequisites,
      completionCriteria: node.criteria('completion_criteria'),
    );
  }

  final kind = switch (type) {
    'knowledge' => CompetencyKind.knowledge,
    'skill' => CompetencyKind.skill,
    _ => throw FormatException('${node.path}.type: unknown node type "$type".'),
  };
  final challenge = node.object('mastery_challenge');
  challenge.checkFields(const {'target_level', 'criteria'});
  return CompetencyNode(
    id: id,
    name: name,
    groupId: groupId,
    difficulty: difficulty,
    description: description,
    prerequisites: prerequisites,
    kind: kind,
    targetMastery: node.mastery('target_mastery'),
    masteryChallenge: MasteryChallenge(
      targetLevel: challenge.mastery('target_level'),
      criteria: challenge.criteria('criteria'),
    ),
  );
}

Prerequisite _prerequisite(_Object edge) {
  edge.checkFields(const {'node_id', 'kind', 'min_mastery'});
  final kind = edge.text('kind');
  return (
    nodeId: edge.text('node_id'),
    kind: switch (kind) {
      'hard' => DependencyKind.hard,
      'soft' => DependencyKind.soft,
      _ => throw FormatException(
        '${edge.path}.kind: unknown dependency kind "$kind".',
      ),
    },
    minMastery: edge.mastery('min_mastery'),
  );
}

/// Keeps field paths on nested objects and array entries for error messages.
final class _Object {
  _Object(Object? value, this.path)
    : fields = value is Map<String, dynamic>
          ? value
          : throw FormatException('$path: expected an object.');

  final String path;
  final Map<String, dynamic> fields;

  T read<T>(String key) {
    if (!fields.containsKey(key)) {
      throw FormatException('$path.$key: missing required field.');
    }
    final value = fields[key];
    if (value is! T) {
      throw FormatException(
        '$path.$key: expected $T, got ${value.runtimeType}.',
      );
    }
    return value;
  }

  _Object object(String key) => _Object(read<Object>(key), '$path.$key');

  Iterable<_Object> objects(String key) sync* {
    for (final (index, value) in read<List<dynamic>>(key).indexed) {
      yield _Object(value, '$path.$key[$index]');
    }
  }

  String text(String key) {
    final value = read<String>(key);
    if (value.trim().isEmpty) {
      throw FormatException('$path.$key: expected non-blank text.');
    }
    return value;
  }

  int integer(String key, {required int min, int? max}) {
    final value = read<int>(key);
    if (value < min || (max != null && value > max)) {
      final range = max == null ? 'at least $min' : '$min through $max';
      throw FormatException('$path.$key: expected $range, got $value.');
    }
    return value;
  }

  int mastery(String key) => integer(key, min: 0, max: 5);

  List<String> criteria(String key) {
    final values = read<List<dynamic>>(key);
    if (values.isEmpty) {
      throw FormatException('$path.$key: expected at least one criterion.');
    }
    final result = <String>[];
    for (final (index, value) in values.indexed) {
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('$path.$key[$index]: expected non-blank text.');
      }
      result.add(value);
    }
    return result;
  }

  void checkFields(Set<String> allowed) {
    for (final key in fields.keys) {
      if (!allowed.contains(key)) {
        throw FormatException('$path.$key: unexpected field.');
      }
    }
  }
}
