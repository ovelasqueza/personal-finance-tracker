import 'package:dartz/dartz.dart';
import '../../entities/categoria.dart';
import '../../repositories/categoria_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class CreateCategoria implements UseCase<void, CreateCategoriaParams> {
  final CategoriaRepository repository;

  CreateCategoria(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateCategoriaParams params) async {
    return await repository.createCategoria(params.categoria);
  }
}

class CreateCategoriaParams {
  final Categoria categoria;

  CreateCategoriaParams({required this.categoria});
}