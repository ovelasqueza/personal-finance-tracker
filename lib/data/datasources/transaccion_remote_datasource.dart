import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaccion_model.dart';

abstract class TransaccionRemoteDataSource {
  Future<List<TransaccionModel>> getTransacciones(String usuarioId);
  Future<TransaccionModel> getTransaccionById(String id);
  Future<void> createTransaccion(TransaccionModel transaccion);
  Future<void> updateTransaccion(TransaccionModel transaccion);
  Future<void> deleteTransaccion(String id);
  Stream<List<TransaccionModel>> watchTransacciones(String usuarioId);
  Future<List<TransaccionModel>> getTransaccionesByDateRange({
    required String usuarioId,
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<List<TransaccionModel>> getTransaccionesByCategory({
    required String usuarioId,
    required String categoriaId,
  });
}

class TransaccionRemoteDataSourceImpl implements TransaccionRemoteDataSource {
  final FirebaseFirestore firestore;

  TransaccionRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<TransaccionModel>> getTransacciones(String usuarioId) async {
    try {
      final querySnapshot = await firestore
          .collection('transacciones')
          .where('usuarioId', isEqualTo: usuarioId)
          .orderBy('fecha', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => TransaccionModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener transacciones: $e');
    }
  }

  @override
  Future<TransaccionModel> getTransaccionById(String id) async {
    try {
      final doc = await firestore.collection('transacciones').doc(id).get();

      if (!doc.exists) {
        throw Exception('Transacción no encontrada');
      }

      return TransaccionModel.fromMap(doc.data()!, doc.id);
    } catch (e) {
      throw Exception('Error al obtener transacción: $e');
    }
  }

  @override
  Future<void> createTransaccion(TransaccionModel transaccion) async {
    try {
      if (transaccion.id.isEmpty) {
        // Generate new document with auto ID
        await firestore
            .collection('transacciones')
            .add(transaccion.toMap());
      } else {
        // Use provided ID
        await firestore
            .collection('transacciones')
            .doc(transaccion.id)
            .set(transaccion.toMap());
      }
    } catch (e) {
      throw Exception('Error al crear transacción: $e');
    }
  }

  @override
  Future<void> updateTransaccion(TransaccionModel transaccion) async {
    try {
      await firestore
          .collection('transacciones')
          .doc(transaccion.id)
          .update(transaccion.toMap());
    } catch (e) {
      throw Exception('Error al actualizar transacción: $e');
    }
  }

  @override
  Future<void> deleteTransaccion(String id) async {
    try {
      await firestore.collection('transacciones').doc(id).delete();
    } catch (e) {
      throw Exception('Error al eliminar transacción: $e');
    }
  }

  @override
  Stream<List<TransaccionModel>> watchTransacciones(String usuarioId) {
    return firestore
        .collection('transacciones')
        .where('usuarioId', isEqualTo: usuarioId)
        .orderBy('fecha', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TransaccionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<List<TransaccionModel>> getTransaccionesByDateRange({
    required String usuarioId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      // Obtener todas las transacciones del usuario y filtrar por fecha en el cliente
      // debido a limitaciones de Firestore con múltiples where clauses
      final querySnapshot = await firestore
          .collection('transacciones')
          .where('usuarioId', isEqualTo: usuarioId)
          .orderBy('fecha', descending: true)
          .get();

      final allTransacciones = querySnapshot.docs
          .map((doc) => TransaccionModel.fromMap(doc.data(), doc.id))
          .toList();

      // Filtrar por rango de fechas en el cliente
      final filteredTransacciones = allTransacciones.where((transaccion) {
        return transaccion.fecha.isAfter(startDate.subtract(const Duration(days: 1))) &&
               transaccion.fecha.isBefore(endDate.add(const Duration(days: 1)));
      }).toList();

      return filteredTransacciones;
    } catch (e) {
      throw Exception('Error al obtener transacciones por rango de fecha: $e');
    }
  }

  @override
  Future<List<TransaccionModel>> getTransaccionesByCategory({
    required String usuarioId,
    required String categoriaId,
  }) async {
    try {
      final querySnapshot = await firestore
          .collection('transacciones')
          .where('usuarioId', isEqualTo: usuarioId)
          .where('categoriaId', isEqualTo: categoriaId)
          .orderBy('fecha', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => TransaccionModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener transacciones por categoría: $e');
    }
  }
}