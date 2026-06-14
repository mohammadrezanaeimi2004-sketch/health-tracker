// ============================================
// Injection Events
// ============================================

import 'package:equatable/equatable.dart';

abstract class InjectionEvent extends Equatable {
  const InjectionEvent();
  @override
  List<Object?> get props => [];
}

class LoadInjections extends InjectionEvent {}

class AddInjection extends InjectionEvent {
  final Map data;
  const AddInjection(this.data);
  @override
  List<Object?> get props => [data];
}

class DeleteInjection extends InjectionEvent {
  final int id;
  const DeleteInjection(this.id);
  @override
  List<Object?> get props => [id];
}
