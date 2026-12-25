class FamilyPlan {
  const FamilyPlan({
    this.homeMeetingSpot = '',
    this.neighborhoodSpot = '',
    this.outOfTownContact = '',
    this.medicalNotes = '',
    this.evacuationRoute = '',
  });

  final String homeMeetingSpot;
  final String neighborhoodSpot;
  final String outOfTownContact;
  final String medicalNotes;
  final String evacuationRoute;

  bool get isComplete =>
      homeMeetingSpot.trim().isNotEmpty &&
      neighborhoodSpot.trim().isNotEmpty &&
      outOfTownContact.trim().isNotEmpty;

  int get filledCount {
    var count = 0;
    if (homeMeetingSpot.trim().isNotEmpty) count++;
    if (neighborhoodSpot.trim().isNotEmpty) count++;
    if (outOfTownContact.trim().isNotEmpty) count++;
    if (medicalNotes.trim().isNotEmpty) count++;
    if (evacuationRoute.trim().isNotEmpty) count++;
    return count;
  }

  FamilyPlan copyWith({
    String? homeMeetingSpot,
    String? neighborhoodSpot,
    String? outOfTownContact,
    String? medicalNotes,
    String? evacuationRoute,
  }) {
    return FamilyPlan(
      homeMeetingSpot: homeMeetingSpot ?? this.homeMeetingSpot,
      neighborhoodSpot: neighborhoodSpot ?? this.neighborhoodSpot,
      outOfTownContact: outOfTownContact ?? this.outOfTownContact,
      medicalNotes: medicalNotes ?? this.medicalNotes,
      evacuationRoute: evacuationRoute ?? this.evacuationRoute,
    );
  }

  Map<String, dynamic> toJson() => {
    'homeMeetingSpot': homeMeetingSpot,
    'neighborhoodSpot': neighborhoodSpot,
    'outOfTownContact': outOfTownContact,
    'medicalNotes': medicalNotes,
    'evacuationRoute': evacuationRoute,
  };

  factory FamilyPlan.fromJson(Map<String, dynamic> json) => FamilyPlan(
    homeMeetingSpot: json['homeMeetingSpot'] as String? ?? '',
    neighborhoodSpot: json['neighborhoodSpot'] as String? ?? '',
    outOfTownContact: json['outOfTownContact'] as String? ?? '',
    medicalNotes: json['medicalNotes'] as String? ?? '',
    evacuationRoute: json['evacuationRoute'] as String? ?? '',
  );
}
