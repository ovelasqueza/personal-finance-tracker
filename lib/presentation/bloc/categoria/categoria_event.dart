import 'package:equatable/equatable.dart';
import '../../../domain/entities/categoria.dart';

abstract class CategoriaEvent extends Equatable {
  const CategoriaEvent();

  @override
  List<Object?> get props => [];
}

class CategoriasLoadRequested extends CategoriaEvent {}

class CategoriasByTypeRequested extends CategoriaEvent {
  final bool esIngreso;

  const CategoriasByTypeRequested({required this.esIngreso});

  @override
  List<Object> get props => [esIngreso];
}

class CategoriaCreateRequested extends CategoriaEvent {
  final Categoria categoria;

  const CategoriaCreateRequested({required this.categoria});

  @override
  List<Object> get props => [categoria];
}

class CategoriaUpdateRequested extends CategoriaEvent {
  final Categoria categoria;

  const CategoriaUpdateRequested({required this.categoria});

  @override
  List<Object> get props => [categoria];
}

class CategoriaDeleteRequested extends CategoriaEvent {
  final String categoriaId;

  const CategoriaDeleteRequested({required this.categoriaId});

  @override
  List<Object> get props => [categoriaId];
}