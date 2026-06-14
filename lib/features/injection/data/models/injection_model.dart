// ============================================
// Injection Model - Hive & Equatable
// ============================================

import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'injection_model.g.dart';

@HiveType(typeId: 2)
class InjectionModel extends Equatable {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int medicationId;
  @HiveField(2)
  final String date;
  @HiveField(3)
  final String time;
  @HiveField(4)
  final String site;
  @HiveField(5)
  final String? note;

  const InjectionModel({
    required this.id,
    required this.medicationId,
    required this.date,
    required this.time,
    required this.site,
    this.note,
  });

  factory InjectionModel.fromJson(Map<String, dynamic> json) => InjectionModel(
        id: json['id'],
        medicationId: json['medication_id'],
        date: json['date'],
        time: json['time'],
        site: json['site'],
        note: json['note'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'medication_id': medicationId,
        'date': date,
        'time': time,
        'site': site,
        'note': note,
      };

  @override
  List<Object?> get props => [id, medicationId, date, time];
}
