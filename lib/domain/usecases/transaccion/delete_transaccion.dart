import 'package:dartz/dartz.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class DeleteTransaccion implements UseCase<void, DeleteTransaccionParams> {
  final TransaccionRepository repository;

  DeleteTransaccion(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteTransaccionParams params) async {
    return await repository.deleteTransaccion(params.transaccionId);
  }
}

class DeleteTransaccionParams {
  final String transaccionId;

  DeleteTransaccionParams({required this.transaccionId});
}