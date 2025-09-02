import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/categoria.dart';
import '../../domain/repositories/categoria_repository.dart';
import '../datasources/categoria_remote_datasource.dart';
import '../models/categoria_model.dart';

class CategoriaRepositoryImpl implements CategoriaRepository {
  final CategoriaRemoteDataSource remoteDataSource;

  CategoriaRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Categoria>>> getCategorias() async {
    try {
      print('🔍 Obteniendo todas las categorías');
      final categorias = await remoteDataSource.getCategorias();
      print('✅ Categorías obtenidas exitosamente: ${categorias.length}');
      return Right(categorias);
    } catch (e) {
      print('❌ Error al obtener categorías: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Categoria>> getCategoriaById(String id) async {
    try {
      print('🔍 Obteniendo categoría por ID: $id');
      final categoria = await remoteDataSource.getCategoriaById(id);
      print('✅ Categoría obtenida exitosamente');
      return Right(categoria);
    } catch (e) {
      print('❌ Error al obtener categoría por ID: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Categoria>>> getCategoriasByType(bool esIngreso) async {
    try {
      print('🔍 Obteniendo categorías por tipo: ${esIngreso ? "Ingreso" : "Gasto"}');
      final categorias = await remoteDataSource.getCategoriasByType(esIngreso);
      print('✅ Categorías por tipo obtenidas: ${categorias.length}');
      return Right(categorias);
    } catch (e) {
      print('❌ Error al obtener categorías por tipo: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createCategoria(Categoria categoria) async {
    try {
      print('🔍 Creando nueva categoría: ${categoria.nombre}');
      final categoriaModel = CategoriaModel.fromEntity(categoria);
      await remoteDataSource.createCategoria(categoriaModel);
      print('✅ Categoría creada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al crear categoría: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateCategoria(Categoria categoria) async {
    try {
      print('🔍 Actualizando categoría: ${categoria.nombre}');
      final categoriaModel = CategoriaModel.fromEntity(categoria);
      await remoteDataSource.updateCategoria(categoriaModel);
      print('✅ Categoría actualizada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al actualizar categoría: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCategoria(String id) async {
    try {
      print('🔍 Eliminando categoría: $id');
      await remoteDataSource.deleteCategoria(id);
      print('✅ Categoría eliminada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al eliminar categoría: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}