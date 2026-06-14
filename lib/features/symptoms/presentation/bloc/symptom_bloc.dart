// ============================================
// Symptom BLoC - State Management
// ============================================

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/symptom_repository_impl.dart';
import 'symptom_event.dart';
import 'symptom_state.dart';

class SymptomBloc extends Bloc<SymptomEvent, SymptomState> {
  final _repo = SymptomRepositoryImpl();

  SymptomBloc() : super(SymptomInitial()) {
    on<LoadSymptoms>(_onLoad);
    on<AddSymptom>(_onAdd);
    on<DeleteSymptom>(_onDelete);
  }

  Future<void> _onLoad(LoadSymptoms event, Emitter<SymptomState> emit) async {
    emit(SymptomLoading());
    try {
      final data = await _repo.getSymptoms();
      emit(SymptomLoaded(data));
    } catch (e) {
      emit(SymptomInitial());
    }
  }

  Future<void> _onAdd(AddSymptom event, Emitter<SymptomState> emit) async {
    await _repo.addSymptom(event.data);
    add(LoadSymptoms());
  }

  Future<void> _onDelete(
      DeleteSymptom event, Emitter<SymptomState> emit) async {
    await _repo.deleteSymptom(event.id);
    add(LoadSymptoms());
  }
}
