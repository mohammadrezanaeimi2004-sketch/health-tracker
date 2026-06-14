// ============================================
// Medication Events
// ============================================

import 'package:equatable/equatable.dart';

abstract class MedicationEvent extends Equatable {
  const MedicationEvent();
  @override
  List<Object?> get props => [];
}

class LoadMedications extends MedicationEvent {}

class AddMedication extends MedicationEvent {
  final Map data;
  const AddMedication(this.data);
  @override
  List<Object?> get props => [data];
}

class DeleteMedication extends MedicationEvent {
  final int id;
  const DeleteMedication(this.id);
  @override
  List<Object?> get props => [id];
}
