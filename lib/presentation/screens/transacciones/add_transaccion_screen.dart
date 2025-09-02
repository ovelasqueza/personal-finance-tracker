import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/categoria.dart';
import '../../../domain/entities/transaccion.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/categoria/categoria_bloc.dart';
import '../../bloc/categoria/categoria_event.dart';
import '../../bloc/categoria/categoria_state.dart';
import '../../bloc/transaccion/transaccion_bloc.dart';
import '../../bloc/transaccion/transaccion_event.dart';
import '../../bloc/transaccion/transaccion_state.dart';

class AddTransaccionScreen extends StatefulWidget {
  const AddTransaccionScreen({super.key});

  @override
  State<AddTransaccionScreen> createState() => _AddTransaccionScreenState();
}

class _AddTransaccionScreenState extends State<AddTransaccionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _montoController = TextEditingController();

  bool _esIngreso = true;
  DateTime _fechaSeleccionada = DateTime.now();
  String? _categoriaId;
  List<Categoria> _categorias = [];

  @override
  void initState() {
    super.initState();
    _loadCategoriasByType();
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descripcionController.dispose();
    _montoController.dispose();
    super.dispose();
  }

  void _loadCategoriasByType() {
    context.read<CategoriaBloc>().add(
      CategoriasByTypeRequested(esIngreso: _esIngreso),
    );
  }

  void _guardarTransaccion() {
    if (_formKey.currentState!.validate()) {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        final now = DateTime.now();
        final transaccion = Transaccion(
          id: DateTime.now().millisecondsSinceEpoch
              .toString(), // Generate unique ID
          usuarioId: authState.usuario.id,
          titulo: _tituloController.text.trim(),
          descripcion: _descripcionController.text.trim(),
          monto: double.parse(_montoController.text),
          esIngreso: _esIngreso,
          fecha: _fechaSeleccionada,
          categoriaId: _categoriaId ?? '',
          fechaCreacion: now,
          fechaActualizacion: now,
        );

        context.read<TransaccionBloc>().add(
          TransaccionCreateRequested(transaccion: transaccion),
        );
      }
    }
  }

  Future<void> _seleccionarFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _fechaSeleccionada) {
      setState(() {
        _fechaSeleccionada = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<TransaccionBloc>()),
        BlocProvider.value(value: context.read<CategoriaBloc>()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Agregar Transacción'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/transacciones'),
          ),
        ),
        body: BlocListener<TransaccionBloc, TransaccionState>(
          listener: (context, state) {
            if (state is TransaccionOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
              // Recargar transacciones antes de navegar
              final authState = context.read<AuthBloc>().state;
              if (authState is AuthAuthenticated) {
                context.read<TransaccionBloc>().add(
                  TransaccionesLoadRequested(usuarioId: authState.usuario.id),
                );
              }
              context.go('/transacciones');
            } else if (state is TransaccionError) {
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
                    // Tipo de transacción
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Tipo de transacción',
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
                                        _categoriaId =
                                            null; // Reset category when type changes
                                      });
                                      _loadCategoriasByType();
                                    },
                                    selected: _esIngreso,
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
                                        _categoriaId =
                                            null; // Reset category when type changes
                                      });
                                      _loadCategoriasByType();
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

                    // Título
                    TextFormField(
                      controller: _tituloController,
                      decoration: const InputDecoration(
                        labelText: 'Título',
                        prefixIcon: Icon(Icons.title),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingresa un título';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Categoría
                    BlocListener<CategoriaBloc, CategoriaState>(
                      listener: (context, state) {
                        if (state is CategoriasLoaded) {
                          setState(() {
                            _categorias = state.categorias;
                          });
                        }
                      },
                      child: DropdownButtonFormField<String>(
                        value: _categoriaId,
                        decoration: const InputDecoration(
                          labelText: 'Categoría',
                          prefixIcon: Icon(Icons.category),
                          border: OutlineInputBorder(),
                        ),
                        items: _categorias.map((categoria) {
                          return DropdownMenuItem<String>(
                            value: categoria.id,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  backgroundColor: categoria.color,
                                  child: Icon(
                                    categoria.icono,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  categoria.nombre,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _categoriaId = value;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor selecciona una categoría';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Descripción
                    TextFormField(
                      controller: _descripcionController,
                      decoration: InputDecoration(
                        labelText:
                            'Descripción del ${_esIngreso ? "ingreso" : "gasto"}',
                        hintText: 'Describe brevemente esta transacción...',
                        prefixIcon: Icon(Icons.description),
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Por favor ingresa una descripción';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Monto
                    TextFormField(
                      controller: _montoController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Monto',
                        prefixIcon: Icon(Icons.attach_money),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingresa un monto';
                        }
                        final double? monto = double.tryParse(value);
                        if (monto == null || monto <= 0) {
                          return 'Por favor ingresa un monto válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Fecha
                    InkWell(
                      onTap: _seleccionarFecha,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Fecha',
                          prefixIcon: Icon(Icons.calendar_today),
                          border: OutlineInputBorder(),
                        ),
                        child: Text(
                          '${_fechaSeleccionada.day}/${_fechaSeleccionada.month}/${_fechaSeleccionada.year}',
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Botón guardar
                    BlocBuilder<TransaccionBloc, TransaccionState>(
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: state is TransaccionLoading
                              ? null
                              : _guardarTransaccion,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: _esIngreso
                                ? Colors.green
                                : Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          child: state is TransaccionLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  'Guardar ${_esIngreso ? "Ingreso" : "Gasto"}',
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
      ),
    );
  }
}
