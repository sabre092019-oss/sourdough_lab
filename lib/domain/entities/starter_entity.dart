import 'package:equatable/equatable.dart';

class StarterEntity extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String flourType;
  final DateTime createdAt;
  final DateTime? lastFedAt;
  final int feedingScheduleHours;
  final String? notes;

  const StarterEntity({
    required this.id,
    required this.userId,
    required this.name,
    required this.flourType,
    required this.createdAt,
    this.lastFedAt,
    this.feedingScheduleHours = 12,
    this.notes,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    name,
    flourType,
    createdAt,
    lastFedAt,
    feedingScheduleHours,
    notes,
  ];
}
