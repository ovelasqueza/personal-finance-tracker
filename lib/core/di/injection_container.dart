import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Data sources
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/transaccion_remote_datasource.dart';
import '../../data/datasources/categoria_remote_datasource.dart';

// Repositories
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/transaccion_repository_impl.dart';
import '../../data/repositories/categoria_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/transaccion_repository.dart';
import '../../domain/repositories/categoria_repository.dart';

// Use cases - Auth
import '../../domain/usecases/auth/sign_in_with_email_and_password.dart';
import '../../domain/usecases/auth/sign_up_with_email_and_password.dart';
import '../../domain/usecases/auth/sign_out.dart';
import '../../domain/usecases/auth/get_current_user.dart';

// Use cases - Transaccion
import '../../domain/usecases/transaccion/get_transacciones.dart';
import '../../domain/usecases/transaccion/create_transaccion.dart';
import '../../domain/usecases/transaccion/update_transaccion.dart';
import '../../domain/usecases/transaccion/delete_transaccion.dart';
import '../../domain/usecases/transaccion/get_transacciones_by_date_range.dart';
import '../../domain/usecases/transaccion/get_transacciones_by_category.dart';

// Use cases - Categoria
import '../../domain/usecases/categoria/get_categorias.dart';
import '../../domain/usecases/categoria/get_categorias_by_type.dart';
import '../../domain/usecases/categoria/create_categoria.dart';
import '../../domain/usecases/categoria/update_categoria.dart';
import '../../domain/usecases/categoria/delete_categoria.dart';

// Blocs
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/transaccion/transaccion_bloc.dart';
import '../../presentation/bloc/categoria/categoria_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      signInWithEmailAndPassword: sl(),
      signUpWithEmailAndPassword: sl(),
      signOut: sl(),
      getCurrentUser: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => SignInWithEmailAndPassword(sl()));
  sl.registerLazySingleton(() => SignUpWithEmailAndPassword(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));

  //! Features - Transaccion
  // Bloc
  sl.registerFactory(
    () => TransaccionBloc(
      getTransacciones: sl(),
      createTransaccion: sl(),
      updateTransaccion: sl(),
      deleteTransaccion: sl(),
      getTransaccionesByDateRange: sl(),
      getTransaccionesByCategory: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTransacciones(sl()));
  sl.registerLazySingleton(() => CreateTransaccion(sl()));
  sl.registerLazySingleton(() => UpdateTransaccion(sl()));
  sl.registerLazySingleton(() => DeleteTransaccion(sl()));
  sl.registerLazySingleton(() => GetTransaccionesByDateRange(sl()));
  sl.registerLazySingleton(() => GetTransaccionesByCategory(sl()));

  //! Features - Categoria
  // Bloc
  sl.registerFactory(
    () => CategoriaBloc(
      getCategorias: sl(),
      getCategoriasByType: sl(),
      createCategoria: sl(),
      updateCategoria: sl(),
      deleteCategoria: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCategorias(sl()));
  sl.registerLazySingleton(() => GetCategoriasByType(sl()));
  sl.registerLazySingleton(() => CreateCategoria(sl()));
  sl.registerLazySingleton(() => UpdateCategoria(sl()));
  sl.registerLazySingleton(() => DeleteCategoria(sl()));

  //! Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<TransaccionRepository>(
    () => TransaccionRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CategoriaRepository>(
    () => CategoriaRepositoryImpl(remoteDataSource: sl()),
  );

  //! Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firestore: sl(),
    ),
  );
  sl.registerLazySingleton<TransaccionRemoteDataSource>(
    () => TransaccionRemoteDataSourceImpl(firestore: sl()),
  );
  sl.registerLazySingleton<CategoriaRemoteDataSource>(
    () => CategoriaRemoteDataSourceImpl(firestore: sl()),
  );

  //! External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
}