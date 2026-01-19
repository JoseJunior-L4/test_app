enum AppointmentStatus { pending, confirmed, refused }

class Appointment {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final int? agentId;
  final int? propertyId;
  final String? message;
  final AppointmentStatus? status;
  final DateTime? scheduledDate;

  Appointment({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.userId,
    this.agentId,
    this.propertyId,
    this.message,
    this.status,
    this.scheduledDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt?.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
      'user_id': userId,
      'agent_id': agentId,
      'property_id': propertyId,
      'message': message,
      'status': status?.name,
      'scheduled_date': scheduledDate?.millisecondsSinceEpoch,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      createdAt: map['created_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['created_at']) : null,
      updatedAt: map['updated_at'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updated_at']) : null,
      userId: map['user_id'],
      agentId: map['agent_id'],
      propertyId: map['property_id'],
      message: map['message'],
      status: map['status'] != null ? AppointmentStatus.values.firstWhere((e) => e.name == map['status']) : null,
      scheduledDate: map['scheduled_date'] != null ? DateTime.fromMillisecondsSinceEpoch(map['scheduled_date']) : null,
    );
  }

  Appointment copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
    int? agentId,
    int? propertyId,
    String? message,
    AppointmentStatus? status,
    DateTime? scheduledDate,
  }) {
    return Appointment(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      agentId: agentId ?? this.agentId,
      propertyId: propertyId ?? this.propertyId,
      message: message ?? this.message,
      status: status ?? this.status,
      scheduledDate: scheduledDate ?? this.scheduledDate,
    );
  }
}
