import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/categoria.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/categoria/categoria_bloc.dart';
import '../../bloc/categoria/categoria_event.dart';
import '../../bloc/categoria/categoria_state.dart';

class AddCategoriaScreen extends StatefulWidget {
  const AddCategoriaScreen({super.key});

  @override
  State<AddCategoriaScreen> createState() => _AddCategoriaScreenState();
}

class _AddCategoriaScreenState extends State<AddCategoriaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();

  bool _esIngreso = true;

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  void _guardarCategoria() {
    if (_formKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        final categoria = Categoria(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          nombre: _nombreController.text.trim(),
          icono: Icons.category,
          color: _esIngreso ? Colors.green : Colors.red,
          esIngreso: _esIngreso,
          usuarioId: authState.usuario.id,
        );

        context.read<CategoriaBloc>().add(
          CategoriaCreateRequested(categoria: categoria),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Categoría'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/categorias'),
        ),
      ),
      body: BlocListener<CategoriaBloc, CategoriaState>(
        listener: (context, state) {
          if (state is CategoriaOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/categorias');
          } else if (state is CategoriaError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Tipo de categoría
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Tipo de categoría',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: RadioListTile<bool>(
                                  title: const Text('Ingreso'),
                                  value: true,
                                  groupValue: _esIngreso,
                                  onChanged: (value) {
                                    setState(() {
                                      _esIngreso = value!;
                                    });
                                  },
                                  activeColor: Colors.green,
                                ),
                              ),
                              Expanded(
                                child: RadioListTile<bool>(
                                  title: const Text('Gasto'),
                                  value: false,
                                  groupValue: _esIngreso,
                                  onChanged: (value) {
                                    setState(() {
                                      _esIngreso = value!;
                                    });
                                  },
                                  activeColor: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Nombre
                  TextFormField(
                    controller: _nombreController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de la categoría',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor ingresa un nombre';
                      }
                      if (value.length < 2) {
                        return 'El nombre debe tener al menos 2 caracteres';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Descripción
                  TextFormField(
                    controller: _descripcionController,
                    decoration: const InputDecoration(
                      labelText: 'Descripción (opcional)',
                      prefixIcon: Icon(Icons.description),
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 32),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Vista previa',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _esIngreso
                                  ? Colors.green
                                  : Colors.red,
                              child: Icon(
                                _esIngreso
                                    ? Icons.trending_up
                                    : Icons.trending_down,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              _nombreController.text.isEmpty
                                  ? 'Nombre de la categoría'
                                  : _nombreController.text,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _nombreController.text.isEmpty
                                    ? Colors.grey
                                    : null,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_descripcionController.text.isNotEmpty)
                                  Text(_descripcionController.text),
                                Text(
                                  _esIngreso ? 'Ingreso' : 'Gasto',
                                  style: TextStyle(
                                    color: _esIngreso
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Botón guardar
                  BlocBuilder<CategoriaBloc, CategoriaState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state is CategoriaLoading
                            ? null
                            : _guardarCategoria,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: _esIngreso
                              ? Colors.green
                              : Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        child: state is CategoriaLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Guardar Categoría',
                                style: const TextStyle(fontSize: 16),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
