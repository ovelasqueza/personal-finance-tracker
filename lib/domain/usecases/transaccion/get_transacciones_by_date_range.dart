import 'package:dartz/dartz.dart';
import '../../entities/transaccion.dart';
import '../../repositories/transaccion_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetTransaccionesByDateRange implements UseCase<List<Transaccion>, GetTransaccionesByDateRangeParams> {
  final TransaccionRepository repository;

  GetTransaccionesByDateRange(this.repository);

  @override
  Future<Either<Failure, List<Transaccion>>> call(GetTransaccionesByDateRangeParams params) async {
    return await repository.getTransaccionesByDateRange(
      usuarioId: params.usuarioId,
      startDate: params.startDate,
      endDate: params.endDate,
    );
  }
}

class GetTransaccionesByDateRangeParams {
  final String usuarioId;
  final DateTime startDate;
  final DateTime endDate;

  GetTransaccionesByDateRangeParams({
    required this.usuarioId,
    required this.startDate,
    required this.endDate,
  });
}