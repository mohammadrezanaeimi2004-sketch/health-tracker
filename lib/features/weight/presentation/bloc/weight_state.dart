// ============================================
// Weight States
// ============================================

import 'package:equatable/equatable.dart';

abstract class WeightState extends Equatable {
  const WeightState();
  @override
  List<Object?> get props => [];
}

class WeightInitial extends WeightState {}

class WeightLoading extends WeightState {}

class WeightLoaded extends WeightState {
  final List weights;
  const WeightLoaded(this.weights);
  @override
  List<Object?> get props => [weights];
}
