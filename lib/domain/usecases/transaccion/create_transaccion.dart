import 'package:dartz/dartz.dart';
import '../../entities/transaccion.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class CreateTransaccion implements UseCase<void, CreateTransaccionParams> {
  final TransaccionRepository repository;

  CreateTransaccion(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateTransaccionParams params) async {
    return await repository.createTransaccion(params.transaccion);
  }
}

class CreateTransaccionParams {
  final Transaccion transaccion;

  CreateTransaccionParams({required this.transaccion});
}