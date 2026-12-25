class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    this.notes = '',
    this.isSystem = false,
  });

  final String id;
  final String name;
  final String role;
  final String phone;
  final String notes;
  final bool isSystem;

  EmergencyContact copyWith({
    String? id,
    String? name,
    String? role,
    String? phone,
    String? notes,
    bool? isSystem,
  }) {
    return EmergencyContact(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
      isSystem: isSystem ?? this.isSystem,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'role': role,
    'phone': phone,
    'notes': notes,
    'isSystem': isSystem,
  };

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        id: json['id'] as String,
        name: json['name'] as String,
        role: json['role'] as String,
        phone: json['phone'] as String,
        notes: json['notes'] as String? ?? '',
        isSystem: json['isSystem'] as bool? ?? false,
      );
}
