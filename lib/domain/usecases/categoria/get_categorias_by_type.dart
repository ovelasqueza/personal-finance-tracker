import 'package:dartz/dartz.dart';
import '../../entities/categoria.dart';
import '../../repositories/categoria_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetCategoriasByType implements UseCase<List<Categoria>, GetCategoriasByTypeParams> {
  final CategoriaRepository repository;

  GetCategoriasByType(this.repository);

  @override
  Future<Either<Failure, List<Categoria>>> call(GetCategoriasByTypeParams params) async {
    return await repository.getCategoriasByType(params.esIngreso);
  }
}

class GetCategoriasByTypeParams {
  final bool esIngreso;

  GetCategoriasByTypeParams({required this.esIngreso});
}