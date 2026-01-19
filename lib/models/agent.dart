class Agent {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final String? firstName;
  final String? lastName;
  final String contact1;
  final String? contact2;
  final String? idImage;
  final String? bio;

  Agent({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.userId,
    this.firstName,
    this.lastName,
    required this.contact1,
    this.contact2,
    this.idImage,
    this.bio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt?.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
      'user_id': userId,
      'first_name': firstName,
      'last_name': lastName,
      'contact1': contact1,
      'contact2': contact2,
      'id_image': idImage,
      'bio': bio,
    };
  }

  factory Agent.fromMap(Map<String, dynamic> map) {
    return Agent(
      id: map['id'],
      createdAt: map['created_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updated_at']) : null,
      userId: map['user_id'],
      firstName: map['first_name'],
      lastName: map['last_name'],
      contact1: map['contact1'],
      contact2: map['contact2'],
      idImage: map['id_image'],
      bio: map['bio'],
    );
  }

  Agent copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
    String? firstName,
    String? lastName,
    String? contact1,
    String? contact2,
    String? idImage,
    String? bio,
  }) {
    return Agent(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      contact1: contact1 ?? this.contact1,
      contact2: contact2 ?? this.contact2,
      idImage: idImage ?? this.idImage,
      bio: bio ?? this.bio,
    );
  }
}
