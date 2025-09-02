import 'package:dartz/dartz.dart';
import '../../entities/usuario.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';

class SignUpWithEmailAndPassword implements UseCase<Usuario, SignUpParams> {
  final AuthRepository repository;

  SignUpWithEmailAndPassword(this.repository);

  @override
  Future<Either<Failure, Usuario>> call(SignUpParams params) async {
    return await repository.signUpWithEmailAndPassword(
      email: params.email,
      password: params.password,
      nombre: params.nombre,
    );
  }
}

class SignUpParams {
  final String email;
  final String password;
  final String nombre;

  SignUpParams({
    required this.email,
    required this.password,
    required this.nombre,
  });
}