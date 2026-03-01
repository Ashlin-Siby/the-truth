import 'package:flutter/material.dart';

enum PhaseStatus { locked, available, inProgress, completed }

class Phase {
  final int id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<ConversationNode> nodes;
  PhaseStatus status;

  Phase({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.nodes,
    this.status = PhaseStatus.locked,
  });
}

class ConversationNode {
  final String id;
  final String message;
  final NodeType type;
  final List<Choice> choices;
  final String? nextNodeId;
  final String? imageAsset;
  final List<Reference>? references;
  final bool isKeyMoment;

  const ConversationNode({
    required this.id,
    required this.message,
    this.type = NodeType.narrator,
    this.choices = const [],
    this.nextNodeId,
    this.imageAsset,
    this.references,
    this.isKeyMoment = false,
  });
}

enum NodeType { narrator, question, insight, proof, analogy, revelation }

class Choice {
  final String text;
  final String nextNodeId;
  final ChoiceType type;

  const Choice({
    required this.text,
    required this.nextNodeId,
    this.type = ChoiceType.neutral,
  });
}

enum ChoiceType { agree, doubt, neutral, curious }

class Reference {
  final String title;
  final String url;
  final ReferenceType type;

  const Reference({
    required this.title,
    required this.url,
    this.type = ReferenceType.article,
  });
}

enum ReferenceType { article, video, bible }

class GameProgress {
  int currentPhase;
  Set<int> completedPhases;
  int totalInsightsUnlocked;
  int totalReferencesViewed;

  GameProgress({
    this.currentPhase = 0,
    Set<int>? completedPhases,
    this.totalInsightsUnlocked = 0,
    this.totalReferencesViewed = 0,
  }) : completedPhases = completedPhases ?? {};

  double get progressPercent => completedPhases.length / 4.0;
}
