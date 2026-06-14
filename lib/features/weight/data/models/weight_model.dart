// ============================================
// Weight Model - Equatable
// ============================================

import 'package:equatable/equatable.dart';

class WeightModel extends Equatable {
  final int id;
  final double weight;
  final String date;
  final String? note;

  const WeightModel({
    required this.id,
    required this.weight,
    required this.date,
    this.note,
  });

  factory WeightModel.fromJson(Map<String, dynamic> json) => WeightModel(
        id: json['id'],
        weight: json['weight'].toDouble(),
        date: json['date'],
        note: json['note'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'weight': weight,
        'date': date,
        'note': note,
      };

  @override
  List<Object?> get props => [id, weight, date];
}
