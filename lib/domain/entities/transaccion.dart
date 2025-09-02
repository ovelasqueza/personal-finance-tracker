import 'package:equatable/equatable.dart';

class Transaccion extends Equatable {
  final String id;
  final String titulo;
  final String descripcion;
  final double monto;
  final String categoriaId;
  final DateTime fecha;
  final bool esIngreso;
  final String usuarioId;
  final DateTime fechaCreacion;
  final DateTime fechaActualizacion;

  const Transaccion({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.monto,
    required this.categoriaId,
    required this.fecha,
    required this.esIngreso,
    required this.usuarioId,
    required this.fechaCreacion,
    required this.fechaActualizacion,
  });

  Transaccion copyWith({
    String? titulo,
    String? descripcion,
    double? monto,
    String? categoriaId,
    DateTime? fecha,
    bool? esIngreso,
  }) {
    return Transaccion(
      id: id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      monto: monto ?? this.monto,
      categoriaId: categoriaId ?? this.categoriaId,
      fecha: fecha ?? this.fecha,
      esIngreso: esIngreso ?? this.esIngreso,
      usuarioId: usuarioId,
      fechaCreacion: fechaCreacion,
      fechaActualizacion: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        titulo,
        descripcion,
        monto,
        categoriaId,
        fecha,
        esIngreso,
        usuarioId,
        fechaCreacion,
        fechaActualizacion,
      ];
}