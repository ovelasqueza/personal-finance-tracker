import 'package:dartz/dartz.dart';
import '../../entities/usuario.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class GetCurrentUser implements UseCaseNoParams<Usuario?> {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  @override
  Future<Either<Failure, Usuario?>> call() async {
    return await repository.getCurrentUser();
  }
}
