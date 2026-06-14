// ============================================
// Symptom Model - Equatable
// ============================================

import 'package:equatable/equatable.dart';

class SymptomModel extends Equatable {
  final int id;
  final String name;
  final int severity;
  final String date;
  final String? note;

  const SymptomModel({
    required this.id,
    required this.name,
    required this.severity,
    required this.date,
    this.note,
  });

  factory SymptomModel.fromJson(Map<String, dynamic> json) => SymptomModel(
        id: json['id'],
        name: json['name'],
        severity: json['severity'],
        date: json['date'],
        note: json['note'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'severity': severity,
        'date': date,
        'note': note,
      };

  @override
  List<Object?> get props => [id, name, severity, date];
}
