import 'package:uuid/uuid.dart';
import '../../domain/entities/transaccion.dart';

class TransaccionModel extends Transaccion {
  const TransaccionModel({
    required super.id,
    required super.titulo,
    required super.descripcion,
    required super.monto,
    required super.categoriaId,
    required super.fecha,
    required super.esIngreso,
    required super.usuarioId,
    required super.fechaCreacion,
    required super.fechaActualizacion,
  });

  factory TransaccionModel.create({
    String? id,
    required String titulo,
    required String descripcion,
    required double monto,
    required String categoriaId,
    required DateTime fecha,
    required bool esIngreso,
    required String usuarioId,
    DateTime? fechaCreacion,
    DateTime? fechaActualizacion,
  }) {
    final now = DateTime.now();
    return TransaccionModel(
      id: id ?? const Uuid().v4(),
      titulo: titulo,
      descripcion: descripcion,
      monto: monto,
      categoriaId: categoriaId,
      fecha: fecha,
      esIngreso: esIngreso,
      usuarioId: usuarioId,
      fechaCreacion: fechaCreacion ?? now,
      fechaActualizacion: fechaActualizacion ?? now,
    );
  }

  factory TransaccionModel.fromMap(Map<String, dynamic> map, String id) {
    return TransaccionModel(
      id: id,
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      monto: (map['monto'] ?? 0.0).toDouble(),
      categoriaId: map['categoriaId'] ?? '',
      fecha: DateTime.parse(map['fecha']),
      esIngreso: map['esIngreso'] ?? false,
      usuarioId: map['usuarioId'] ?? '',
      fechaCreacion: DateTime.parse(map['fechaCreacion']),
      fechaActualizacion: DateTime.parse(map['fechaActualizacion']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'monto': monto,
      'categoriaId': categoriaId,
      'fecha': fecha.toIso8601String(),
      'esIngreso': esIngreso,
      'usuarioId': usuarioId,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'fechaActualizacion': fechaActualizacion.toIso8601String(),
    };
  }

  factory TransaccionModel.fromEntity(Transaccion transaccion) {
    return TransaccionModel(
      id: transaccion.id,
      titulo: transaccion.titulo,
      descripcion: transaccion.descripcion,
      monto: transaccion.monto,
      categoriaId: transaccion.categoriaId,
      fecha: transaccion.fecha,
      esIngreso: transaccion.esIngreso,
      usuarioId: transaccion.usuarioId,
      fechaCreacion: transaccion.fechaCreacion,
      fechaActualizacion: transaccion.fechaActualizacion,
    );
  }

  @override
  TransaccionModel copyWith({
    String? titulo,
    String? descripcion,
    double? monto,
    String? categoriaId,
    DateTime? fecha,
    bool? esIngreso,
  }) {
    return TransaccionModel(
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
}