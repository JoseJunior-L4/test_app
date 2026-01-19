enum PropertyListingType { sale, rent }

class Property {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? title;
  final String? description;
  final double? price;
  final int? beds;
  final int? bath;
  final PropertyListingType? listingType;
  final bool? featured;
  final double? areaSqft;
  final int? agentId;

  Property({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.title,
    this.description,
    this.price,
    this.beds,
    this.bath,
    this.listingType,
    this.featured,
    this.areaSqft,
    this.agentId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt?.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
      'title': title,
      'description': description,
      'price': price,
      'beds': beds,
      'bath': bath,
      'listing_type': listingType?.name,
      'featured': featured != null ? (featured == true ? 1 : 0) : null,
      'area_sqft': areaSqft,
      'agent_id': agentId,
    };
  }

  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'],
      createdAt: map['created_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updated_at']) : null,
      title: map['title'],
      description: map['description'],
      price: map['price']?.toDouble(),
      beds: map['beds'],
      bath: map['bath'],
      listingType: map['listing_type'] != null ? PropertyListingType.values.firstWhere((e) => e.name == map['listing_type']) : null,
      featured: map['featured'] != null ? map['featured'] == 1 : null,
      areaSqft: map['area_sqft']?.toDouble(),
      agentId: map['agent_id'],
    );
  }

  Property copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? title,
    String? description,
    double? price,
    int? beds,
    int? bath,
    PropertyListingType? listingType,
    bool? featured,
    double? areaSqft,
    int? agentId,
  }) {
    return Property(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      beds: beds ?? this.beds,
      bath: bath ?? this.bath,
      listingType: listingType ?? this.listingType,
      featured: featured ?? this.featured,
      areaSqft: areaSqft ?? this.areaSqft,
      agentId: agentId ?? this.agentId,
    );
  }
}
