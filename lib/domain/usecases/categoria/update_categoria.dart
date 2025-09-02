import 'package:dartz/dartz.dart';
import '../../entities/categoria.dart';
import '../../repositories/categoria_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class UpdateCategoria implements UseCase<void, UpdateCategoriaParams> {
  final CategoriaRepository repository;

  UpdateCategoria(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateCategoriaParams params) async {
    return await repository.updateCategoria(params.categoria);
  }
}

class UpdateCategoriaParams {
  final Categoria categoria;

  UpdateCategoriaParams({required this.categoria});
}