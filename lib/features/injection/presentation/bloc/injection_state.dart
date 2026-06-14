// ============================================
// Injection States
// ============================================

import 'package:equatable/equatable.dart';

abstract class InjectionState extends Equatable {
  const InjectionState();
  @override
  List<Object?> get props => [];
}

class InjectionInitial extends InjectionState {}

class InjectionLoading extends InjectionState {}

class InjectionLoaded extends InjectionState {
  final List injections;
  final List medications;
  const InjectionLoaded(this.injections, this.medications);
  @override
  List<Object?> get props => [injections, medications];
}

class InjectionError extends InjectionState {
  final String message;
  const InjectionError(this.message);
  @override
  List<Object?> get props => [message];
}
