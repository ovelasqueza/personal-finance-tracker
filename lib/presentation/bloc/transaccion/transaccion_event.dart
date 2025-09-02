import 'package:equatable/equatable.dart';
import '../../../domain/entities/transaccion.dart';

abstract class TransaccionEvent extends Equatable {
  const TransaccionEvent();

  @override
  List<Object?> get props => [];
}

class TransaccionesLoadRequested extends TransaccionEvent {
  final String usuarioId;

  const TransaccionesLoadRequested({required this.usuarioId});

  @override
  List<Object> get props => [usuarioId];
}

class TransaccionCreateRequested extends TransaccionEvent {
  final Transaccion transaccion;

  const TransaccionCreateRequested({required this.transaccion});

  @override
  List<Object> get props => [transaccion];
}

class TransaccionUpdateRequested extends TransaccionEvent {
  final Transaccion transaccion;

  const TransaccionUpdateRequested({required this.transaccion});

  @override
  List<Object> get props => [transaccion];
}

class TransaccionDeleteRequested extends TransaccionEvent {
  final String transaccionId;

  const TransaccionDeleteRequested({required this.transaccionId});

  @override
  List<Object> get props => [transaccionId];
}

class TransaccionesByDateRangeRequested extends TransaccionEvent {
  final String usuarioId;
  final DateTime startDate;
  final DateTime endDate;

  const TransaccionesByDateRangeRequested({
    required this.usuarioId,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [usuarioId, startDate, endDate];
}

class TransaccionesByCategoryRequested extends TransaccionEvent {
  final String usuarioId;
  final String categoriaId;

  const TransaccionesByCategoryRequested({
    required this.usuarioId,
    required this.categoriaId,
  });

  @override
  List<Object> get props => [usuarioId, categoriaId];
}