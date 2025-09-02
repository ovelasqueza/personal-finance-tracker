import 'package:flutter/material.dart';
import '../../domain/entities/categoria.dart';

class CategoriaModel extends Categoria {
  const CategoriaModel({
    required super.id,
    required super.nombre,
    required super.icono,
    required super.color,
    required super.esIngreso,
    required super.usuarioId,
  });

  factory CategoriaModel.fromMap(Map<String, dynamic> map, String id) {
    return CategoriaModel(
      id: id,
      nombre: map['nombre'] ?? '',
      icono: IconData(map['icono'], fontFamily: 'MaterialIcons'),
      color: Color(map['color']),
      esIngreso: map['esIngreso'] ?? false,
      usuarioId: map['usuarioId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'icono': icono.codePoint,
      'color': color.value,
      'esIngreso': esIngreso,
      'usuarioId': usuarioId,
    };
  }

  factory CategoriaModel.fromEntity(Categoria categoria) {
    return CategoriaModel(
      id: categoria.id,
      nombre: categoria.nombre,
      icono: categoria.icono,
      color: categoria.color,
      esIngreso: categoria.esIngreso,
      usuarioId: categoria.usuarioId,
    );
  }

  // Categorías predeterminadas
  static List<CategoriaModel> categoriasDefault = [
    // Gastos
    const CategoriaModel(
      id: '1',
      nombre: 'Alimentación',
      icono: Icons.restaurant,
      color: Colors.orange,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '2',
      nombre: 'Transporte',
      icono: Icons.directions_car,
      color: Colors.blue,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '3',
      nombre: 'Entretenimiento',
      icono: Icons.movie,
      color: Colors.purple,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '4',
      nombre: 'Salud',
      icono: Icons.local_hospital,
      color: Colors.red,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '5',
      nombre: 'Educación',
      icono: Icons.school,
      color: Colors.green,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '6',
      nombre: 'Compras',
      icono: Icons.shopping_bag,
      color: Colors.pink,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '7',
      nombre: 'Servicios',
      icono: Icons.build,
      color: Colors.brown,
      esIngreso: false,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '8',
      nombre: 'Otros Gastos',
      icono: Icons.more_horiz,
      color: Colors.grey,
      esIngreso: false,
      usuarioId: '',
    ),
    // Ingresos
    const CategoriaModel(
      id: '9',
      nombre: 'Salario',
      icono: Icons.work,
      color: Colors.green,
      esIngreso: true,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '10',
      nombre: 'Freelance',
      icono: Icons.computer,
      color: Colors.teal,
      esIngreso: true,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '11',
      nombre: 'Inversiones',
      icono: Icons.trending_up,
      color: Colors.indigo,
      esIngreso: true,
      usuarioId: '',
    ),
    const CategoriaModel(
      id: '12',
      nombre: 'Otros Ingresos',
      icono: Icons.attach_money,
      color: Colors.lightGreen,
      esIngreso: true,
      usuarioId: '',
    ),
  ];
}