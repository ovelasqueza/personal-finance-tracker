import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/auth/sign_in_with_email_and_password.dart';
import '../../../domain/usecases/auth/sign_up_with_email_and_password.dart';
import '../../../domain/usecases/auth/sign_out.dart';
import '../../../domain/usecases/auth/get_current_user.dart';
import '../../../core/errors/failures.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInWithEmailAndPassword signInWithEmailAndPassword;
  final SignUpWithEmailAndPassword signUpWithEmailAndPassword;
  final SignOut signOut;
  final GetCurrentUser getCurrentUser;

  AuthBloc({
    required this.signInWithEmailAndPassword,
    required this.signUpWithEmailAndPassword,
    required this.signOut,
    required this.getCurrentUser,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthSignInRequested>(_onAuthSignInRequested);
    on<AuthSignUpRequested>(_onAuthSignUpRequested);
    on<AuthSignOutRequested>(_onAuthSignOutRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await getCurrentUser();

    result.fold((failure) => emit(const AuthUnauthenticated()), (usuario) {
      if (usuario != null) {
        emit(AuthAuthenticated(usuario: usuario));
      } else {
        emit(const AuthUnauthenticated());
      }
    });
  }

  Future<void> _onAuthSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await signInWithEmailAndPassword(
      SignInParams(email: event.email, password: event.password),
    );

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (usuario) => emit(AuthAuthenticated(usuario: usuario)),
    );
  }

  Future<void> _onAuthSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await signUpWithEmailAndPassword(
      SignUpParams(
        email: event.email,
        password: event.password,
        nombre: event.nombre,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (usuario) => emit(AuthAuthenticated(usuario: usuario)),
    );
  }

  Future<void> _onAuthSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await signOut();

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  String _mapFailureToMessage(failure) {
    switch (failure.runtimeType) {
      case AuthFailure _:
        return 'Error de autenticación';
      case NetworkFailure _:
        return 'Error de conexión';
      case ServerFailure _:
        return 'Error del servidor';
      default:
        return 'Error inesperado';
    }
  }
}
