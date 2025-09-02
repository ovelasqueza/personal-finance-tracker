import 'package:equatable/equatable.dart';

class Usuario extends Equatable {
  final String id;
  final String email;
  final String nombre;
  final DateTime fechaCreacion;

  const Usuario({
    required this.id,
    required this.email,
    required this.nombre,
    required this.fechaCreacion,
  });

  @override
  List<Object?> get props => [id, email, nombre, fechaCreacion];
}