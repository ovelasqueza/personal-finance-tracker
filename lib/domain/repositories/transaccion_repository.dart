import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/transaccion.dart';

abstract class TransaccionRepository {
  Future<Either<Failure, List<Transaccion>>> getTransacciones(String usuarioId);

  Future<Either<Failure, Transaccion>> getTransaccionById(String id);

  Future<Either<Failure, void>> createTransaccion(Transaccion transaccion);

  Future<Either<Failure, void>> updateTransaccion(Transaccion transaccion);

  Future<Either<Failure, void>> deleteTransaccion(String id);

  Stream<List<Transaccion>> watchTransacciones(String usuarioId);

  Future<Either<Failure, List<Transaccion>>> getTransaccionesByDateRange({
    required String usuarioId,
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, List<Transaccion>>> getTransaccionesByCategory({
    required String usuarioId,
    required String categoriaId,
  });
}