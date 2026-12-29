import 'package:flutter/material.dart';

/// One step in a [SystemDesign] flow.
class SystemNode {
  const SystemNode(this.title, this.caption, this.detail);
  final String title, caption, detail;
}

/// How one shipped system works, shown in the "Engineering" section.
class SystemDesign {
  const SystemDesign({
    required this.name,
    required this.project,
    required this.color,
    required this.summary,
    required this.nodes,
    required this.decisions,
    required this.codeFile,
    required this.code,
  });

  final String name;

  /// Title of the matching entry in `PortfolioData.projects`.
  final String project;
  final Color color;
  final String summary;
  final List<SystemNode> nodes;

  /// (what I chose, why).
  final List<(String, String)> decisions;
  final String codeFile, code;
}
