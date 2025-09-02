import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/categoria/get_categorias.dart';
import '../../../domain/usecases/categoria/get_categorias_by_type.dart';
import '../../../domain/usecases/categoria/create_categoria.dart';
import '../../../domain/usecases/categoria/update_categoria.dart';
import '../../../domain/usecases/categoria/delete_categoria.dart';
import '../../../core/errors/failures.dart';
import 'categoria_event.dart';
import 'categoria_state.dart';

class CategoriaBloc extends Bloc<CategoriaEvent, CategoriaState> {
  final GetCategorias getCategorias;
  final GetCategoriasByType getCategoriasByType;
  final CreateCategoria createCategoria;
  final UpdateCategoria updateCategoria;
  final DeleteCategoria deleteCategoria;

  CategoriaBloc({
    required this.getCategorias,
    required this.getCategoriasByType,
    required this.createCategoria,
    required this.updateCategoria,
    required this.deleteCategoria,
  }) : super(CategoriaInitial()) {
    on<CategoriasLoadRequested>(_onCategoriasLoadRequested);
    on<CategoriasByTypeRequested>(_onCategoriasByTypeRequested);
    on<CategoriaCreateRequested>(_onCategoriaCreateRequested);
    on<CategoriaUpdateRequested>(_onCategoriaUpdateRequested);
    on<CategoriaDeleteRequested>(_onCategoriaDeleteRequested);
  }

  Future<void> _onCategoriasLoadRequested(
    CategoriasLoadRequested event,
    Emitter<CategoriaState> emit,
  ) async {
    emit(CategoriaLoading());

    final result = await getCategorias();

    result.fold(
      (failure) => emit(CategoriaError(message: _mapFailureToMessage(failure))),
      (categorias) => emit(CategoriasLoaded(categorias: categorias)),
    );
  }

  Future<void> _onCategoriasByTypeRequested(
    CategoriasByTypeRequested event,
    Emitter<CategoriaState> emit,
  ) async {
    emit(CategoriaLoading());

    final result = await getCategoriasByType(
      GetCategoriasByTypeParams(esIngreso: event.esIngreso),
    );

    result.fold(
      (failure) => emit(CategoriaError(message: _mapFailureToMessage(failure))),
      (categorias) => emit(CategoriasLoaded(categorias: categorias)),
    );
  }

  Future<void> _onCategoriaCreateRequested(
    CategoriaCreateRequested event,
    Emitter<CategoriaState> emit,
  ) async {
    emit(CategoriaLoading());

    final result = await createCategoria(
      CreateCategoriaParams(categoria: event.categoria),
    );

    result.fold(
      (failure) => emit(CategoriaError(message: _mapFailureToMessage(failure))),
      (_) => emit(
        const CategoriaOperationSuccess(
          message: 'Categoría creada exitosamente',
        ),
      ),
    );
  }

  Future<void> _onCategoriaUpdateRequested(
    CategoriaUpdateRequested event,
    Emitter<CategoriaState> emit,
  ) async {
    emit(CategoriaLoading());

    final result = await updateCategoria(
      UpdateCategoriaParams(categoria: event.categoria),
    );

    result.fold(
      (failure) => emit(CategoriaError(message: _mapFailureToMessage(failure))),
      (_) => emit(
        const CategoriaOperationSuccess(
          message: 'Categoría actualizada exitosamente',
        ),
      ),
    );
  }

  Future<void> _onCategoriaDeleteRequested(
    CategoriaDeleteRequested event,
    Emitter<CategoriaState> emit,
  ) async {
    emit(CategoriaLoading());

    final result = await deleteCategoria(
      DeleteCategoriaParams(categoriaId: event.categoriaId),
    );

    result.fold(
      (failure) => emit(CategoriaError(message: _mapFailureToMessage(failure))),
      (_) => emit(
        const CategoriaOperationSuccess(
          message: 'Categoría eliminada exitosamente',
        ),
      ),
    );
  }

  String _mapFailureToMessage(failure) {
    switch (failure.runtimeType) {
      case ServerFailure _:
        return 'Error del servidor';
      case NetworkFailure _:
        return 'Error de conexión';
      case CacheFailure _:
        return 'Error de caché';
      default:
        return 'Error inesperado';
    }
  }
}
