import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Categoria extends Equatable {
  final String id;
  final String nombre;
  final IconData icono;
  final Color color;
  final bool esIngreso;
  final String usuarioId;

  const Categoria({
    required this.id,
    required this.nombre,
    required this.icono,
    required this.color,
    required this.esIngreso,
    required this.usuarioId,
  });

  @override
  List<Object?> get props => [id, nombre, icono, color, esIngreso, usuarioId];
}