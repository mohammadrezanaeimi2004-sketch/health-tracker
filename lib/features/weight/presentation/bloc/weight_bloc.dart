// ============================================
// Weight BLoC - State Management
// ============================================

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/weight_repository_impl.dart';
import 'weight_event.dart';
import 'weight_state.dart';

class WeightBloc extends Bloc<WeightEvent, WeightState> {
  final _repo = WeightRepositoryImpl();

  WeightBloc() : super(WeightInitial()) {
    on<LoadWeights>(_onLoad);
    on<AddWeight>(_onAdd);
    on<DeleteWeight>(_onDelete);
  }

  Future<void> _onLoad(LoadWeights event, Emitter<WeightState> emit) async {
    emit(WeightLoading());
    try {
      final data = await _repo.getWeights();
      emit(WeightLoaded(data));
    } catch (e) {
      emit(WeightInitial());
    }
  }

  Future<void> _onAdd(AddWeight event, Emitter<WeightState> emit) async {
    await _repo.addWeight(event.data);
    add(LoadWeights());
  }

  Future<void> _onDelete(DeleteWeight event, Emitter<WeightState> emit) async {
    await _repo.deleteWeight(event.id);
    add(LoadWeights());
  }
}
