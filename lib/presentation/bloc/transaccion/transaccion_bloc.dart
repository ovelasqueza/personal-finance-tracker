import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/transaccion/get_transacciones.dart';
import '../../../domain/usecases/transaccion/create_transaccion.dart';
import '../../../domain/usecases/transaccion/update_transaccion.dart';
import '../../../domain/usecases/transaccion/delete_transaccion.dart';
import '../../../domain/usecases/transaccion/get_transacciones_by_date_range.dart';
import '../../../domain/usecases/transaccion/get_transacciones_by_category.dart';
import '../../../core/errors/failures.dart';
import 'transaccion_event.dart';
import 'transaccion_state.dart';

class TransaccionBloc extends Bloc<TransaccionEvent, TransaccionState> {
  final GetTransacciones getTransacciones;
  final CreateTransaccion createTransaccion;
  final UpdateTransaccion updateTransaccion;
  final DeleteTransaccion deleteTransaccion;
  final GetTransaccionesByDateRange getTransaccionesByDateRange;
  final GetTransaccionesByCategory getTransaccionesByCategory;

  TransaccionBloc({
    required this.getTransacciones,
    required this.createTransaccion,
    required this.updateTransaccion,
    required this.deleteTransaccion,
    required this.getTransaccionesByDateRange,
    required this.getTransaccionesByCategory,
  }) : super(TransaccionInitial()) {
    on<TransaccionesLoadRequested>(_onTransaccionesLoadRequested);
    on<TransaccionCreateRequested>(_onTransaccionCreateRequested);
    on<TransaccionUpdateRequested>(_onTransaccionUpdateRequested);
    on<TransaccionDeleteRequested>(_onTransaccionDeleteRequested);
    on<TransaccionesByDateRangeRequested>(_onTransaccionesByDateRangeRequested);
    on<TransaccionesByCategoryRequested>(_onTransaccionesByCategoryRequested);
  }

  Future<void> _onTransaccionesLoadRequested(
    TransaccionesLoadRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await getTransacciones(
      GetTransaccionesParams(usuarioId: event.usuarioId),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (transacciones) => emit(TransaccionesLoaded(transacciones: transacciones)),
    );
  }

  Future<void> _onTransaccionCreateRequested(
    TransaccionCreateRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await createTransaccion(
      CreateTransaccionParams(transaccion: event.transaccion),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (_) => emit(const TransaccionOperationSuccess(message: 'Transacción creada exitosamente')),
    );
  }

  Future<void> _onTransaccionUpdateRequested(
    TransaccionUpdateRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await updateTransaccion(
      UpdateTransaccionParams(transaccion: event.transaccion),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (_) => emit(const TransaccionOperationSuccess(message: 'Transacción actualizada exitosamente')),
    );
  }

  Future<void> _onTransaccionDeleteRequested(
    TransaccionDeleteRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await deleteTransaccion(
      DeleteTransaccionParams(transaccionId: event.transaccionId),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (_) => emit(const TransaccionOperationSuccess(message: 'Transacción eliminada exitosamente')),
    );
  }

  Future<void> _onTransaccionesByDateRangeRequested(
    TransaccionesByDateRangeRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await getTransaccionesByDateRange(
      GetTransaccionesByDateRangeParams(
        usuarioId: event.usuarioId,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (transacciones) => emit(TransaccionesLoaded(transacciones: transacciones)),
    );
  }

  Future<void> _onTransaccionesByCategoryRequested(
    TransaccionesByCategoryRequested event,
    Emitter<TransaccionState> emit,
  ) async {
    emit(TransaccionLoading());
    
    final result = await getTransaccionesByCategory(
      GetTransaccionesByCategoryParams(
        usuarioId: event.usuarioId,
        categoriaId: event.categoriaId,
      ),
    );
    
    result.fold(
      (failure) => emit(TransaccionError(message: _mapFailureToMessage(failure))),
      (transacciones) => emit(TransaccionesLoaded(transacciones: transacciones)),
    );
  }

  String _mapFailureToMessage(failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Error del servidor';
      case NetworkFailure:
        return 'Error de conexión';
      case CacheFailure:
        return 'Error de caché';
      default:
        return 'Error inesperado';
    }
  }
}