import 'package:dartz/dartz.dart';
import '../../entities/transaccion.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetTransaccionesByCategory implements UseCase<List<Transaccion>, GetTransaccionesByCategoryParams> {
  final TransaccionRepository repository;

  GetTransaccionesByCategory(this.repository);

  @override
  Future<Either<Failure, List<Transaccion>>> call(GetTransaccionesByCategoryParams params) async {
    return await repository.getTransaccionesByCategory(
      usuarioId: params.usuarioId,
      categoriaId: params.categoriaId,
    );
  }
}

class GetTransaccionesByCategoryParams {
  final String usuarioId;
  final String categoriaId;

  GetTransaccionesByCategoryParams({
    required this.usuarioId,
    required this.categoriaId,
  });
}