import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/categoria.dart';

abstract class CategoriaRepository {
  Future<Either<Failure, List<Categoria>>> getCategorias();

  Future<Either<Failure, Categoria>> getCategoriaById(String id);

  Future<Either<Failure, List<Categoria>>> getCategoriasByType(bool esIngreso);

  Future<Either<Failure, void>> createCategoria(Categoria categoria);

  Future<Either<Failure, void>> updateCategoria(Categoria categoria);

  Future<Either<Failure, void>> deleteCategoria(String id);
}