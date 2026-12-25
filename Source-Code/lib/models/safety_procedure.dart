import 'package:material_ui/material_ui.dart';

class SafetyProcedure {
  const SafetyProcedure({
    required this.id,
    required this.title,
    required this.tag,
    required this.durationHint,
    required this.summary,
    required this.icon,
    required this.color,
    required this.steps,
    required this.keyReminder,
  });

  final String id;
  final String title;
  final String tag;
  final String durationHint;
  final String summary;
  final IconData icon;
  final Color color;
  final List<ProcedureStep> steps;
  final String keyReminder;
}

class ProcedureStep {
  const ProcedureStep({required this.title, required this.detail});

  final String title;
  final String detail;
}
