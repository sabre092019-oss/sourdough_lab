import '../../domain/entities/starter_entity.dart';

class StarterModel {
  final String id;
  final String userId;
  final String name;
  final String flourType;
  final DateTime createdAt;
  final DateTime? lastFedAt;
  final int feedingScheduleHours;
  final String? notes;

  StarterModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.flourType,
    required this.createdAt,
    this.lastFedAt,
    this.feedingScheduleHours = 12,
    this.notes,
  });

  factory StarterModel.fromJson(Map<String, dynamic> json) {
    return StarterModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      flourType: json['flour_type'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastFedAt: json['last_fed_at'] != null
          ? DateTime.parse(json['last_fed_at'] as String)
          : null,
      feedingScheduleHours: json['feeding_schedule'] as int? ?? 12,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'flour_type': flourType,
      'created_at': createdAt.toIso8601String(),
      'last_fed_at': lastFedAt?.toIso8601String(),
      'feeding_schedule': feedingScheduleHours,
      'notes': notes,
    };
  }

  StarterEntity toEntity() {
    return StarterEntity(
      id: id,
      userId: userId,
      name: name,
      flourType: flourType,
      createdAt: createdAt,
      lastFedAt: lastFedAt,
      feedingScheduleHours: feedingScheduleHours,
      notes: notes,
    );
  }

  factory StarterModel.fromEntity(StarterEntity entity) {
    return StarterModel(
      id: entity.id,
      userId: entity.userId,
      name: entity.name,
      flourType: entity.flourType,
      createdAt: entity.createdAt,
      lastFedAt: entity.lastFedAt,
      feedingScheduleHours: entity.feedingScheduleHours,
      notes: entity.notes,
    );
  }
}
