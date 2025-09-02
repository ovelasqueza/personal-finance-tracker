import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario_model.dart';

abstract class AuthRemoteDataSource {
  Future<UsuarioModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UsuarioModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String nombre,
  });

  Future<void> signOut();

  Future<UsuarioModel?> getCurrentUser();

  Stream<UsuarioModel?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<UsuarioModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception('Usuario no encontrado');
      }

      final userDoc = await firestore
          .collection('usuarios')
          .doc(credential.user!.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('Datos de usuario no encontrados');
      }

      return UsuarioModel.fromMap(userDoc.data()!, credential.user!.uid);
    } catch (e) {
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  @override
  Future<UsuarioModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String nombre,
  }) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception('Error al crear usuario');
      }

      final usuario = UsuarioModel(
        id: credential.user!.uid,
        email: email,
        nombre: nombre,
        fechaCreacion: DateTime.now(),
      );

      await firestore
          .collection('usuarios')
          .doc(credential.user!.uid)
          .set(usuario.toMap());

      return usuario;
    } catch (e) {
      throw Exception('Error al registrar usuario: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await firebaseAuth.signOut();
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }

  @override
  Future<UsuarioModel?> getCurrentUser() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return null;

      final userDoc = await firestore
          .collection('usuarios')
          .doc(user.uid)
          .get();

      if (!userDoc.exists) return null;

      return UsuarioModel.fromMap(userDoc.data()!, user.uid);
    } catch (e) {
      throw Exception('Error al obtener usuario actual: $e');
    }
  }

  @override
  Stream<UsuarioModel?> get authStateChanges {
    return firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;

      try {
        final userDoc = await firestore
            .collection('usuarios')
            .doc(user.uid)
            .get();

        if (!userDoc.exists) return null;

        return UsuarioModel.fromMap(userDoc.data()!, user.uid);
      } catch (e) {
        return null;
      }
    });
  }
}