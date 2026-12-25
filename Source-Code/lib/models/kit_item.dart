class KitItem {
  const KitItem({
    required this.id,
    required this.name,
    required this.category,
    required this.quantityHint,
    this.isEssential = true,
    this.isChecked = false,
    this.isCustom = false,
  });

  final String id;
  final String name;
  final String category;
  final String quantityHint;
  final bool isEssential;
  final bool isChecked;
  final bool isCustom;

  KitItem copyWith({
    String? id,
    String? name,
    String? category,
    String? quantityHint,
    bool? isEssential,
    bool? isChecked,
    bool? isCustom,
  }) {
    return KitItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantityHint: quantityHint ?? this.quantityHint,
      isEssential: isEssential ?? this.isEssential,
      isChecked: isChecked ?? this.isChecked,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'quantityHint': quantityHint,
    'isEssential': isEssential,
    'isChecked': isChecked,
    'isCustom': isCustom,
  };

  factory KitItem.fromJson(Map<String, dynamic> json) => KitItem(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    quantityHint: json['quantityHint'] as String? ?? '1x',
    isEssential: json['isEssential'] as bool? ?? true,
    isChecked: json['isChecked'] as bool? ?? false,
    isCustom: json['isCustom'] as bool? ?? false,
  );
}
