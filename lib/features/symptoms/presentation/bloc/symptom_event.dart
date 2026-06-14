// ============================================
// Symptom Events
// ============================================

import 'package:equatable/equatable.dart';

abstract class SymptomEvent extends Equatable {
  const SymptomEvent();
  @override
  List<Object?> get props => [];
}

class LoadSymptoms extends SymptomEvent {}

class AddSymptom extends SymptomEvent {
  final Map data;
  const AddSymptom(this.data);
  @override
  List<Object?> get props => [data];
}

class DeleteSymptom extends SymptomEvent {
  final int id;
  const DeleteSymptom(this.id);
  @override
  List<Object?> get props => [id];
}
