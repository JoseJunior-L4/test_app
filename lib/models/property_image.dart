class Propertyimage {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final bool? isPrimary;
  final int? propertyId;

  Propertyimage({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.isPrimary,
    this.propertyId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt?.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
      'image_url': imageUrl,
      'is_primary': isPrimary != null ? (isPrimary == true ? 1 : 0) : null,
      'property_id': propertyId,
    };
  }

  factory Propertyimage.fromMap(Map<String, dynamic> map) {
    return Propertyimage(
      id: map['id'],
      createdAt: map['created_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updated_at']) : null,
      imageUrl: map['image_url'],
      isPrimary: map['is_primary'] != null ? map['is_primary'] == 1 : null,
      propertyId: map['property_id'],
    );
  }

  Propertyimage copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    bool? isPrimary,
    int? propertyId,
  }) {
    return Propertyimage(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      isPrimary: isPrimary ?? this.isPrimary,
      propertyId: propertyId ?? this.propertyId,
    );
  }
}
