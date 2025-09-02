import 'package:dartz/dartz.dart';
import '../../entities/transaccion.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class UpdateTransaccion implements UseCase<void, UpdateTransaccionParams> {
  final TransaccionRepository repository;

  UpdateTransaccion(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateTransaccionParams params) async {
    return await repository.updateTransaccion(params.transaccion);
  }
}

class UpdateTransaccionParams {
  final Transaccion transaccion;

  UpdateTransaccionParams({required this.transaccion});
}