import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Usuario>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final usuario = await remoteDataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Right(usuario);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Usuario>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String nombre,
  }) async {
    try {
      final usuario = await remoteDataSource.signUpWithEmailAndPassword(
        email: email,
        password: password,
        nombre: nombre,
      );
      return Right(usuario);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Usuario?>> getCurrentUser() async {
    try {
      final usuario = await remoteDataSource.getCurrentUser();
      return Right(usuario);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Stream<Usuario?> get authStateChanges {
    return remoteDataSource.authStateChanges;
  }
}