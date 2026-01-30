class DealResponse {
  final String id;
  final Map<String, dynamic> properties;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool archived;

  DealResponse({
    required this.id,
    required this.properties,
    required this.createdAt,
    this.updatedAt,
    required this.archived,
  });

  factory DealResponse.fromJson(Map<String, dynamic> json) {
    return DealResponse(
      id: json['id'] as String,
      properties: Map<String, dynamic>.from(json['properties'] ?? {}),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      archived: json['archived'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'properties': properties,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'archived': archived,
    };
  }
}