// ============================================
// Symptom States
// ============================================

import 'package:equatable/equatable.dart';

abstract class SymptomState extends Equatable {
  const SymptomState();
  @override
  List<Object?> get props => [];
}

class SymptomInitial extends SymptomState {}

class SymptomLoading extends SymptomState {}

class SymptomLoaded extends SymptomState {
  final List symptoms;
  const SymptomLoaded(this.symptoms);
  @override
  List<Object?> get props => [symptoms];
}
