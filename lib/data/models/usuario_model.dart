import '../../domain/entities/usuario.dart';

class UsuarioModel extends Usuario {
  const UsuarioModel({
    required super.id,
    required super.email,
    required super.nombre,
    required super.fechaCreacion,
  });

  factory UsuarioModel.fromMap(Map<String, dynamic> map, String id) {
    return UsuarioModel(
      id: id,
      email: map['email'] ?? '',
      nombre: map['nombre'] ?? '',
      fechaCreacion: DateTime.parse(map['fechaCreacion']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'nombre': nombre,
      'fechaCreacion': fechaCreacion.toIso8601String(),
    };
  }

  factory UsuarioModel.fromEntity(Usuario usuario) {
    return UsuarioModel(
      id: usuario.id,
      email: usuario.email,
      nombre: usuario.nombre,
      fechaCreacion: usuario.fechaCreacion,
    );
  }
}