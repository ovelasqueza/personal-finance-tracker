import 'package:equatable/equatable.dart';
import '../../../domain/entities/transaccion.dart';

abstract class TransaccionState extends Equatable {
  const TransaccionState();

  @override
  List<Object?> get props => [];
}

class TransaccionInitial extends TransaccionState {}

class TransaccionLoading extends TransaccionState {}

class TransaccionesLoaded extends TransaccionState {
  final List<Transaccion> transacciones;

  const TransaccionesLoaded({required this.transacciones});

  @override
  List<Object> get props => [transacciones];
}

class TransaccionOperationSuccess extends TransaccionState {
  final String message;

  const TransaccionOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class TransaccionError extends TransaccionState {
  final String message;

  const TransaccionError({required this.message});

  @override
  List<Object> get props => [message];
}