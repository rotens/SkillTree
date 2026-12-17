part of 'skill_tree_definition.dart';

typedef Dependent = ({SkillTreeNode node, Prerequisite requirement});

/// Incoming edges live on each node. Outgoing edges reference the same requirements.
final class SkillTreeGraph {
  factory SkillTreeGraph(
    Iterable<SkillGroup> groups,
    Iterable<SkillTreeNode> nodes,
  ) {
    final groupsById = _index(groups, (group) => group.id, 'group');
    final nodesById = _index(nodes, (node) => node.id, 'node');
    final outgoing = {for (final id in nodesById.keys) id: <Dependent>[]};
    final roots = <SkillTreeNode>[];
    final warnings = <String>[];

    for (final node in nodesById.values) {
      if (!groupsById.containsKey(node.groupId)) {
        throw FormatException(
          'Node "${node.id}": unknown group "${node.groupId}".',
        );
      }
      if (node.prerequisites.isEmpty) roots.add(node);
      final prerequisiteIds = <String>{};
      for (final requirement in node.prerequisites) {
        final source = nodesById[requirement.nodeId];
        final context =
            'Node "${node.id}", prerequisite "${requirement.nodeId}"';
        if (!prerequisiteIds.add(requirement.nodeId)) {
          throw FormatException('$context: duplicate dependency.');
        }
        if (source == null) {
          throw FormatException('$context: unknown node.');
        }
        if (source == node) {
          throw FormatException('$context: self-dependency.');
        }
        if (source is! CompetencyNode) {
          throw FormatException(
            '$context: cannot require mastery of a project.',
          );
        }
        if (requirement.minMastery > source.targetMastery) {
          warnings.add(
            '$context: min_mastery ${requirement.minMastery} exceeds default target ${source.targetMastery}.',
          );
        }
        outgoing[source.id]!.add((node: node, requirement: requirement));
      }
    }

    _checkAcyclic(nodesById.values, roots, outgoing);
    return SkillTreeGraph._(
      Map.unmodifiable(groupsById),
      Map.unmodifiable(nodesById),
      Map.unmodifiable({
        for (final entry in outgoing.entries)
          entry.key: List<Dependent>.unmodifiable(entry.value),
      }),
      List.unmodifiable(roots),
      List.unmodifiable(warnings),
    );
  }

  SkillTreeGraph._(
    this.groupsById,
    this.nodesById,
    this.dependentsById,
    this.roots,
    this.warnings,
  );

  final Map<String, SkillGroup> groupsById;
  final Map<String, SkillTreeNode> nodesById;
  final Map<String, List<Dependent>> dependentsById;

  /// Structural roots have neither hard nor soft prerequisites.
  final List<SkillTreeNode> roots;
  final List<String> warnings;
}

Map<String, T> _index<T>(
  Iterable<T> items,
  String Function(T) idOf,
  String type,
) {
  final result = <String, T>{};
  for (final item in items) {
    final id = idOf(item);
    if (result.containsKey(id)) {
      throw FormatException('Duplicate $type id "$id".');
    }
    result[id] = item;
  }
  return result;
}

// Kahn's algorithm counts both kinds of edge, including in disconnected components.
void _checkAcyclic(
  Iterable<SkillTreeNode> nodes,
  List<SkillTreeNode> roots,
  Map<String, List<Dependent>> outgoing,
) {
  final remaining = {
    for (final node in nodes) node.id: node.prerequisites.length,
  };
  final ready = roots.toList();
  while (ready.isNotEmpty) {
    final source = ready.removeLast();
    for (final edge in outgoing[source.id]!) {
      final id = edge.node.id;
      final count = remaining[id]! - 1;
      remaining[id] = count;
      if (count == 0) ready.add(edge.node);
    }
  }

  final blocked = remaining.keys.where((id) => remaining[id]! > 0);
  if (blocked.isNotEmpty) {
    throw FormatException(
      'Dependency cycle detected. Blocked nodes: ${blocked.join(", ")}.',
    );
  }
}
