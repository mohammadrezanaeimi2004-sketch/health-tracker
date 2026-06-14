// ============================================
// Weight Events
// ============================================

import 'package:equatable/equatable.dart';

abstract class WeightEvent extends Equatable {
  const WeightEvent();
  @override
  List<Object?> get props => [];
}

class LoadWeights extends WeightEvent {}

class AddWeight extends WeightEvent {
  final Map data;
  const AddWeight(this.data);
  @override
  List<Object?> get props => [data];
}

class DeleteWeight extends WeightEvent {
  final int id;
  const DeleteWeight(this.id);
  @override
  List<Object?> get props => [id];
}
