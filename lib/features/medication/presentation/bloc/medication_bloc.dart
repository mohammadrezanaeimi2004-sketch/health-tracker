// ============================================
// Medication BLoC - State Management
// ============================================

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../data/repositories/medication_repository_impl.dart';
import '../../domain/usecases/get_medications_usecase.dart';
import 'medication_event.dart';
import 'medication_state.dart';

class MedicationBloc extends Bloc<MedicationEvent, MedicationState> {
  final MedicationRepository _repo;
  final GetMedicationsUseCase _getMeds;

  MedicationBloc()
      : _repo = MedicationRepositoryImpl(),
        _getMeds = GetMedicationsUseCase(MedicationRepositoryImpl()),
        super(MedicationInitial()) {
    on<LoadMedications>(_onLoad);
    on<AddMedication>(_onAdd);
    on<DeleteMedication>(_onDelete);
  }

  // Load medications
  Future<void> _onLoad(
      LoadMedications event, Emitter<MedicationState> emit) async {
    emit(MedicationLoading());
    try {
      final data = await _getMeds();
      emit(MedicationLoaded(data));
    } catch (e) {
      emit(MedicationError(e.toString()));
    }
  }

  // Add medication
  Future<void> _onAdd(
      AddMedication event, Emitter<MedicationState> emit) async {
    await _repo.addMedication(event.data);
    add(LoadMedications());
  }

  // Delete medication
  Future<void> _onDelete(
      DeleteMedication event, Emitter<MedicationState> emit) async {
    await _repo.deleteMedication(event.id);
    add(LoadMedications());
  }
}
