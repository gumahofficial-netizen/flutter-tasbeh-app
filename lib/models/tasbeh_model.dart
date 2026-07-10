class TasbehModel {
  final int id;
  final String name;
  int count;
  int targetCount;
  DateTime lastModified;

  TasbehModel({
    required this.id,
    required this.name,
    this.count = 0,
    this.targetCount = 0,
    DateTime? lastModified,
  }) : lastModified = lastModified ?? DateTime.now();

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'count': count,
      'targetCount': targetCount,
      'lastModified': lastModified.toIso8601String(),
    };
  }

  // Create from JSON
  factory TasbehModel.fromJson(Map<String, dynamic> json) {
    return TasbehModel(
      id: json['id'] as int,
      name: json['name'] as String,
      count: json['count'] as int? ?? 0,
      targetCount: json['targetCount'] as int? ?? 0,
      lastModified: DateTime.parse(json['lastModified'] as String),
    );
  }

  // Copy with method
  TasbehModel copyWith({
    int? id,
    String? name,
    int? count,
    int? targetCount,
    DateTime? lastModified,
  }) {
    return TasbehModel(
      id: id ?? this.id,
      name: name ?? this.name,
      count: count ?? this.count,
      targetCount: targetCount ?? this.targetCount,
      lastModified: lastModified ?? this.lastModified,
    );
  }
}