import 'package:dartz/dartz.dart';
import '../../repositories/categoria_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class DeleteCategoria implements UseCase<void, DeleteCategoriaParams> {
  final CategoriaRepository repository;

  DeleteCategoria(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteCategoriaParams params) async {
    return await repository.deleteCategoria(params.categoriaId);
  }
}

class DeleteCategoriaParams {
  final String categoriaId;

  DeleteCategoriaParams({required this.categoriaId});
}