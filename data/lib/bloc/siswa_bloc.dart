// lib/bloc/siswa_bloc.dart
// BLoC untuk manage state CRUD siswa - simplified tanpa part files

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/siswa.dart';
import '../services/supabase_services.dart';

class SiswaBloc extends Bloc<SiswaEvent, SiswaState> {
  final SupabaseService _service = SupabaseService();

  SiswaBloc() : super(SiswaInitial()) {
    on<LoadSiswa>(_onLoadSiswa);
    on<CreateSiswa>(_onCreateSiswa);
    on<UpdateSiswa>(_onUpdateSiswa);
    on<DeleteSiswa>(_onDeleteSiswa);
  }

  Future<void> _onLoadSiswa(LoadSiswa event, Emitter<SiswaState> emit) async {
    emit(SiswaLoading());
    try {
      final siswas = await _service.getAllSiswa();
      emit(SiswaLoaded(siswas));
    } catch (e) {
      emit(SiswaError(e.toString()));
    }
  }

  Future<void> _onCreateSiswa(CreateSiswa event, Emitter<SiswaState> emit) async {
    emit(SiswaLoading());
    try {
      await _service.insertSiswa(event.siswa);
      final siswas = await _service.getAllSiswa();
      emit(SiswaLoaded(siswas));
    } catch (e) {
      emit(SiswaError(e.toString()));
    }
  }

  Future<void> _onUpdateSiswa(UpdateSiswa event, Emitter<SiswaState> emit) async {
    emit(SiswaLoading());
    try {
      await _service.updateSiswa(event.siswa);
      final siswas = await _service.getAllSiswa();
      emit(SiswaLoaded(siswas));
    } catch (e) {
      emit(SiswaError(e.toString()));
    }
  }

  Future<void> _onDeleteSiswa(DeleteSiswa event, Emitter<SiswaState> emit) async {
    emit(SiswaLoading());
    try {
      await _service.deleteSiswa(event.id);
      final siswas = await _service.getAllSiswa();
      emit(SiswaLoaded(siswas));
    } catch (e) {
      emit(SiswaError(e.toString()));
    }
  }
}

// Events
abstract class SiswaEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadSiswa extends SiswaEvent {}

class CreateSiswa extends SiswaEvent {
  final Siswa siswa;
  CreateSiswa(this.siswa);
  @override
  List<Object?> get props => [siswa];
}

class UpdateSiswa extends SiswaEvent {
  final Siswa siswa;
  UpdateSiswa(this.siswa);
  @override
  List<Object?> get props => [siswa];
}

class DeleteSiswa extends SiswaEvent {
  final String id;
  DeleteSiswa(this.id);
  @override
  List<Object?> get props => [id];
}

// States
abstract class SiswaState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiswaInitial extends SiswaState {}

class SiswaLoading extends SiswaState {}

class SiswaLoaded extends SiswaState {
  final List<Siswa> siswas;
  SiswaLoaded(this.siswas);
  @override
  List<Object?> get props => [siswas];
}

class SiswaError extends SiswaState {
  final String message;
  SiswaError(this.message);
  @override
  List<Object?> get props => [message];
}