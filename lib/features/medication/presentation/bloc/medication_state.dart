// ============================================
// Medication States
// ============================================

import 'package:equatable/equatable.dart';

abstract class MedicationState extends Equatable {
  const MedicationState();
  @override
  List<Object?> get props => [];
}

class MedicationInitial extends MedicationState {}

class MedicationLoading extends MedicationState {}

class MedicationLoaded extends MedicationState {
  final List medications;
  const MedicationLoaded(this.medications);
  @override
  List<Object?> get props => [medications];
}

class MedicationError extends MedicationState {
  final String message;
  const MedicationError(this.message);
  @override
  List<Object?> get props => [message];
}
