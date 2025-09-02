import 'package:dartz/dartz.dart';
import '../../entities/categoria.dart';
import '../../repositories/categoria_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetCategorias implements UseCaseNoParams<List<Categoria>> {
  final CategoriaRepository repository;

  GetCategorias(this.repository);

  @override
  Future<Either<Failure, List<Categoria>>> call() async {
    return await repository.getCategorias();
  }
}