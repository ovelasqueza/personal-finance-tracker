import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/transaccion.dart';
import '../../domain/repositories/transaccion_repository.dart';
import '../datasources/transaccion_remote_datasource.dart';
import '../models/transaccion_model.dart';

class TransaccionRepositoryImpl implements TransaccionRepository {
  final TransaccionRemoteDataSource remoteDataSource;

  TransaccionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Transaccion>>> getTransacciones(String usuarioId) async {
    try {
      print('🔍 Obteniendo transacciones para usuario: $usuarioId');
      final transacciones = await remoteDataSource.getTransacciones(usuarioId);
      print('✅ Transacciones obtenidas exitosamente: ${transacciones.length}');
      return Right(transacciones);
    } catch (e) {
      print('❌ Error al obtener transacciones: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Transaccion>> getTransaccionById(String id) async {
    try {
      print('🔍 Obteniendo transacción por ID: $id');
      final transaccion = await remoteDataSource.getTransaccionById(id);
      print('✅ Transacción obtenida exitosamente');
      return Right(transaccion);
    } catch (e) {
      print('❌ Error al obtener transacción por ID: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createTransaccion(Transaccion transaccion) async {
    try {
      print('🔍 Creando nueva transacción: ${transaccion.titulo}');
      final transaccionModel = TransaccionModel.fromEntity(transaccion);
      await remoteDataSource.createTransaccion(transaccionModel);
      print('✅ Transacción creada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al crear transacción: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateTransaccion(Transaccion transaccion) async {
    try {
      print('🔍 Actualizando transacción: ${transaccion.titulo}');
      final transaccionModel = TransaccionModel.fromEntity(transaccion);
      await remoteDataSource.updateTransaccion(transaccionModel);
      print('✅ Transacción actualizada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al actualizar transacción: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTransaccion(String id) async {
    try {
      print('🔍 Eliminando transacción: $id');
      await remoteDataSource.deleteTransaccion(id);
      print('✅ Transacción eliminada exitosamente');
      return const Right(null);
    } catch (e) {
      print('❌ Error al eliminar transacción: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<Transaccion>> watchTransacciones(String usuarioId) {
    return remoteDataSource.watchTransacciones(usuarioId)
        .map((transacciones) => transacciones.cast<Transaccion>());
  }

  @override
  Future<Either<Failure, List<Transaccion>>> getTransaccionesByDateRange({
    required String usuarioId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      print('🔍 Obteniendo transacciones por rango de fechas para usuario: $usuarioId');
      final transacciones = await remoteDataSource.getTransaccionesByDateRange(
        usuarioId: usuarioId,
        startDate: startDate,
        endDate: endDate,
      );
      print('✅ Transacciones por rango obtenidas: ${transacciones.length}');
      return Right(transacciones);
    } catch (e) {
      print('❌ Error al obtener transacciones por rango: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Transaccion>>> getTransaccionesByCategory({
    required String usuarioId,
    required String categoriaId,
  }) async {
    try {
      print('🔍 Obteniendo transacciones por categoría para usuario: $usuarioId, categoría: $categoriaId');
      final transacciones = await remoteDataSource.getTransaccionesByCategory(
        usuarioId: usuarioId,
        categoriaId: categoriaId,
      );
      print('✅ Transacciones por categoría obtenidas: ${transacciones.length}');
      return Right(transacciones);
    } catch (e) {
      print('❌ Error al obtener transacciones por categoría: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}