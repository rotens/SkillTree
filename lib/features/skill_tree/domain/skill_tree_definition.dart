part 'skill_tree_graph.dart';

final class SkillTreeDefinition {
  SkillTreeDefinition({
    required this.formatVersion,
    required this.treeId,
    required this.name,
    required this.description,
    required this.language,
    required Map<int, String> masteryScale,
    required this.progressDefaults,
    required Iterable<SkillGroup> groups,
    required Iterable<SkillTreeNode> nodes,
  }) : masteryScale = Map.unmodifiable(masteryScale),
       graph = SkillTreeGraph(groups, nodes);

  final String formatVersion;
  final String treeId;
  final String name;
  final String description;
  final String language;
  final Map<int, String> masteryScale;
  final ProgressDefaults progressDefaults;
  final SkillTreeGraph graph;
}

typedef ProgressDefaults = ({int mastery, int xp, bool projectCompleted});
typedef SkillGroup = ({String id, String name});

enum DependencyKind { hard, soft }

typedef Prerequisite = ({String nodeId, DependencyKind kind, int minMastery});

sealed class SkillTreeNode {
  SkillTreeNode({
    required this.id,
    required this.name,
    required this.groupId,
    required this.difficulty,
    required this.description,
    required Iterable<Prerequisite> prerequisites,
  }) : prerequisites = List.unmodifiable(prerequisites);

  final String id;
  final String name;
  final String groupId;
  final int difficulty;
  final String description;
  final List<Prerequisite> prerequisites;
}

enum CompetencyKind { knowledge, skill }

final class CompetencyNode extends SkillTreeNode {
  CompetencyNode({
    required super.id,
    required super.name,
    required super.groupId,
    required super.difficulty,
    required super.description,
    required super.prerequisites,
    required this.kind,
    required this.targetMastery,
    required this.masteryChallenge,
  });

  final CompetencyKind kind;
  final int targetMastery;
  final MasteryChallenge masteryChallenge;
}

final class MasteryChallenge {
  MasteryChallenge({
    required this.targetLevel,
    required Iterable<String> criteria,
  }) : criteria = List.unmodifiable(criteria);

  final int targetLevel;
  final List<String> criteria;
}

final class ProjectNode extends SkillTreeNode {
  ProjectNode({
    required super.id,
    required super.name,
    required super.groupId,
    required super.difficulty,
    required super.description,
    required super.prerequisites,
    required Iterable<String> completionCriteria,
  }) : completionCriteria = List.unmodifiable(completionCriteria);

  final List<String> completionCriteria;
}
