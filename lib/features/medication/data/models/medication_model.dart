// ============================================
// Medication Model - Hive & Equatable
// ============================================

import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'medication_model.g.dart';

@HiveType(typeId: 1)
class MedicationModel extends Equatable {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String dosage;
  @HiveField(3)
  final String frequency;
  @HiveField(4)
  final List<String> reminders;

  const MedicationModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.reminders,
  });

  factory MedicationModel.fromJson(Map<String, dynamic> json) =>
      MedicationModel(
        id: json['id'],
        name: json['name'],
        dosage: json['dosage'],
        frequency: json['frequency'],
        reminders: List<String>.from(json['reminders']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'dosage': dosage,
        'frequency': frequency,
        'reminders': reminders,
      };

  @override
  List<Object?> get props => [id, name, dosage];
}
