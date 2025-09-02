import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/usuario.dart';

abstract class AuthRepository {
  Future<Either<Failure, Usuario>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, Usuario>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String nombre,
  });

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, Usuario?>> getCurrentUser();

  Stream<Usuario?> get authStateChanges;
}