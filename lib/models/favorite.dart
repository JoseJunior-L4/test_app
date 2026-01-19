class Favorite {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final int? propertyId;

  Favorite({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.userId,
    this.propertyId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt?.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
      'user_id': userId,
      'property_id': propertyId,
    };
  }

  factory Favorite.fromMap(Map<String, dynamic> map) {
    return Favorite(
      id: map['id'],
      createdAt: map['created_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updated_at']) : null,
      userId: map['user_id'],
      propertyId: map['property_id'],
    );
  }

  Favorite copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
    int? propertyId,
  }) {
    return Favorite(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      propertyId: propertyId ?? this.propertyId,
    );
  }
}
