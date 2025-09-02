import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/transaccion.dart';
import '../../../domain/entities/categoria.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/transaccion/transaccion_bloc.dart';
import '../../bloc/transaccion/transaccion_event.dart';
import '../../bloc/transaccion/transaccion_state.dart';
import '../../bloc/categoria/categoria_bloc.dart';
import '../../bloc/categoria/categoria_event.dart';
import '../../bloc/categoria/categoria_state.dart';

class TransaccionesScreen extends StatefulWidget {
  const TransaccionesScreen({super.key});

  @override
  State<TransaccionesScreen> createState() => _TransaccionesScreenState();
}

class _TransaccionesScreenState extends State<TransaccionesScreen> {
  @override
  void initState() {
    super.initState();
    _loadTransacciones();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Recargar transacciones cada vez que se regrese a esta pantalla
    _loadTransacciones();
  }

  void _loadTransacciones() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<TransaccionBloc>().add(
        TransaccionesLoadRequested(usuarioId: authState.usuario.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TransaccionBloc, TransaccionState>(
        builder: (context, state) {
          if (state is TransaccionLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TransaccionError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadTransacciones,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          } else if (state is TransaccionesLoaded) {
            if (state.transacciones.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.receipt_long,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No hay transacciones',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Agrega tu primera transacción',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => context.go('/transacciones/add'),
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar Transacción'),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                _loadTransacciones();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.transacciones.length,
                itemBuilder: (context, index) {
                  final transaccion = state.transacciones[index];
                  return _buildTransaccionCard(transaccion);
                },
              ),
            );
          }

          return const Center(child: Text('Cargando transacciones...'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/transacciones/add'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTransaccionCard(Transaccion transaccion) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: transaccion.esIngreso ? Colors.green : Colors.red,
          child: Icon(
            transaccion.esIngreso ? Icons.add : Icons.remove,
            color: Colors.white,
          ),
        ),
        title: Text(
          transaccion.titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (transaccion.descripcion.isNotEmpty)
              Text(transaccion.descripcion),
            Text(
              '${transaccion.fecha.day}/${transaccion.fecha.month}/${transaccion.fecha.year}',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        trailing: Text(
          '\$${transaccion.monto.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: transaccion.esIngreso ? Colors.green : Colors.red,
          ),
        ),
        onTap: () {
          _showTransaccionModal(context, transaccion);
        },
      ),
    );
  }

  void _showTransaccionModal(BuildContext context, Transaccion transaccion) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransaccionModal(transaccion: transaccion),
    );
  }
}

class TransaccionModal extends StatefulWidget {
  final Transaccion transaccion;

  const TransaccionModal({super.key, required this.transaccion});

  @override
  State<TransaccionModal> createState() => _TransaccionModalState();
}

class _TransaccionModalState extends State<TransaccionModal> {
  late TextEditingController _tituloController;
  late TextEditingController _descripcionController;
  late TextEditingController _montoController;
  late bool _esIngreso;
  late DateTime _fechaSeleccionada;
  String? _categoriaId;
  List<Categoria> _categorias = [];
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.transaccion.titulo);
    _descripcionController = TextEditingController(text: widget.transaccion.descripcion);
    _montoController = TextEditingController(text: widget.transaccion.monto.toString());
    _esIngreso = widget.transaccion.esIngreso;
    _fechaSeleccionada = widget.transaccion.fecha;
    _categoriaId = widget.transaccion.categoriaId;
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

  void _seleccionarFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _fechaSeleccionada) {
      setState(() {
        _fechaSeleccionada = picked;
      });
    }
  }

  void _actualizarTransaccion() {
    if (_formKey.currentState!.validate()) {
      final transaccionActualizada = Transaccion(
        id: widget.transaccion.id,
        usuarioId: widget.transaccion.usuarioId,
        titulo: _tituloController.text.trim(),
        descripcion: _descripcionController.text.trim(),
        monto: double.parse(_montoController.text),
        esIngreso: _esIngreso,
        fecha: _fechaSeleccionada,
        categoriaId: _categoriaId ?? '',
        fechaCreacion: widget.transaccion.fechaCreacion,
        fechaActualizacion: DateTime.now(),
      );

      context.read<TransaccionBloc>().add(
        TransaccionUpdateRequested(transaccion: transaccionActualizada),
      );
    }
  }

  void _eliminarTransaccion() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Transacción'),
        content: const Text('¿Estás seguro de que deseas eliminar esta transacción? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<TransaccionBloc>().add(
                TransaccionDeleteRequested(transaccionId: widget.transaccion.id),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return BlocListener<TransaccionBloc, TransaccionState>(
            listener: (context, state) {
              if (state is TransaccionOperationSuccess) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
                // Recargar transacciones
                final authState = context.read<AuthBloc>().state;
                if (authState is AuthAuthenticated) {
                  context.read<TransaccionBloc>().add(
                    TransaccionesLoadRequested(usuarioId: authState.usuario.id),
                  );
                }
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
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Handle bar
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Editar Transacción',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: _eliminarTransaccion,
                            icon: const Icon(Icons.delete, color: Colors.red),
                            tooltip: 'Eliminar transacción',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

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
                                          _categoriaId = null;
                                          _loadCategoriasByType();
                                        });
                                      },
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
                                          _categoriaId = null;
                                          _loadCategoriasByType();
                                        });
                                      },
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


                      BlocListener<CategoriaBloc, CategoriaState>(
                        listener: (context, state) {
                          if (state is CategoriasLoaded) {
                            setState(() {
                              _categorias = state.categorias;

                              if (_categoriaId != null && 
                                  !_categorias.any((cat) => cat.id == _categoriaId)) {
                                _categoriaId = null;
                              }
                            });
                          }
                        },
                        child: DropdownButtonFormField<String>(
                          value: _categorias.any((cat) => cat.id == _categoriaId) ? _categoriaId : null,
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
                                  Expanded(
                                    child: Text(
                                      categoria.nombre,
                                      overflow: TextOverflow.ellipsis,
                                    ),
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
                          labelText: 'Descripción del ${_esIngreso ? "ingreso" : "gasto"}',
                          hintText: 'Describe brevemente esta transacción...',
                          prefixIcon: const Icon(Icons.description),
                          border: const OutlineInputBorder(),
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

                      // Botones
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Cancelar'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: BlocBuilder<TransaccionBloc, TransaccionState>(
                              builder: (context, state) {
                                return ElevatedButton(
                                  onPressed: state is TransaccionLoading
                                      ? null
                                      : _actualizarTransaccion,
                                  style: ElevatedButton.styleFrom(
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
                                      : const Text('Actualizar'),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
