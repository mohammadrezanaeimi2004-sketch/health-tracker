// ============================================
// Injection BLoC - State Management
// ============================================

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/injection_repository_impl.dart';
import '../../domain/usecases/get_injections_usecase.dart';
import 'injection_event.dart';
import 'injection_state.dart';

class InjectionBloc extends Bloc<InjectionEvent, InjectionState> {
  final _repo = InjectionRepositoryImpl();
  late final GetInjectionsUseCase _getInjs;

  InjectionBloc() : super(InjectionInitial()) {
    _getInjs = GetInjectionsUseCase(_repo);
    on<LoadInjections>(_onLoad);
    on<AddInjection>(_onAdd);
    on<DeleteInjection>(_onDelete);
  }

  // Load injections & medications
  Future<void> _onLoad(
      LoadInjections event, Emitter<InjectionState> emit) async {
    emit(InjectionLoading());
    try {
      final data = await _getInjs();
      emit(InjectionLoaded(data['injections']!, data['medications']!));
    } catch (e) {
      emit(InjectionError(e.toString()));
    }
  }

  // Add new injection
  Future<void> _onAdd(AddInjection event, Emitter<InjectionState> emit) async {
    await _repo.addInjection(event.data);
    add(LoadInjections());
  }

  // Delete injection
  Future<void> _onDelete(
      DeleteInjection event, Emitter<InjectionState> emit) async {
    await _repo.deleteInjection(event.id);
    add(LoadInjections());
  }
}
