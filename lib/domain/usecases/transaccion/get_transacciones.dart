import 'package:dartz/dartz.dart';
import '../../entities/transaccion.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetTransacciones implements UseCase<List<Transaccion>, GetTransaccionesParams> {
  final TransaccionRepository repository;

  GetTransacciones(this.repository);

  @override
  Future<Either<Failure, List<Transaccion>>> call(GetTransaccionesParams params) async {
    return await repository.getTransacciones(params.usuarioId);
  }
}

class GetTransaccionesParams {
  final String usuarioId;

  GetTransaccionesParams({required this.usuarioId});
}