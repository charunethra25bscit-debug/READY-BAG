import 'package:material_ui/material_ui.dart';

enum DisasterCategory { geological, weather, fireAndWater }

extension DisasterCategoryLabel on DisasterCategory {
  String get label => switch (this) {
    DisasterCategory.geological => 'Geological',
    DisasterCategory.weather => 'Weather',
    DisasterCategory.fireAndWater => 'Fire & Water',
  };
}

class DisasterGuide {
  const DisasterGuide({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.riskLevel,
    required this.accentColor,
    required this.icon,
    required this.overview,
    required this.warningSigns,
    required this.beforeSteps,
    required this.duringSteps,
    required this.afterSteps,
    required this.dos,
    required this.donts,
  });

  final String id;
  final String title;
  final String subtitle;
  final DisasterCategory category;
  final String riskLevel;
  final Color accentColor;
  final IconData icon;
  final String overview;
  final List<String> warningSigns;
  final List<String> beforeSteps;
  final List<String> duringSteps;
  final List<String> afterSteps;
  final List<String> dos;
  final List<String> donts;

  int get totalSteps =>
      beforeSteps.length + duringSteps.length + afterSteps.length;
}
