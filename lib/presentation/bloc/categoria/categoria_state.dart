import 'package:equatable/equatable.dart';
import '../../../domain/entities/categoria.dart';

abstract class CategoriaState extends Equatable {
  const CategoriaState();

  @override
  List<Object?> get props => [];
}

class CategoriaInitial extends CategoriaState {}

class CategoriaLoading extends CategoriaState {}

class CategoriasLoaded extends CategoriaState {
  final List<Categoria> categorias;

  const CategoriasLoaded({required this.categorias});

  @override
  List<Object> get props => [categorias];
}

class CategoriaOperationSuccess extends CategoriaState {
  final String message;

  const CategoriaOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class CategoriaError extends CategoriaState {
  final String message;

  const CategoriaError({required this.message});

  @override
  List<Object> get props => [message];
}