import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/categoria_model.dart';

abstract class CategoriaRemoteDataSource {
  Future<List<CategoriaModel>> getCategorias();
  Future<CategoriaModel> getCategoriaById(String id);
  Future<List<CategoriaModel>> getCategoriasByType(bool esIngreso);
  Future<void> createCategoria(CategoriaModel categoria);
  Future<void> updateCategoria(CategoriaModel categoria);
  Future<void> deleteCategoria(String id);
}

class CategoriaRemoteDataSourceImpl implements CategoriaRemoteDataSource {
  final FirebaseFirestore firestore;

  CategoriaRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<CategoriaModel>> getCategorias() async {
    try {
      final querySnapshot = await firestore
          .collection('categorias')
          .orderBy('nombre')
          .get();

      final categorias = querySnapshot.docs
          .map((doc) => CategoriaModel.fromMap(doc.data(), doc.id))
          .toList();

      // Si no hay categorías en Firestore, devolver las predeterminadas
      if (categorias.isEmpty) {
        return CategoriaModel.categoriasDefault;
      }

      return categorias;
    } catch (e) {
      // En caso de error, devolver categorías predeterminadas
      return CategoriaModel.categoriasDefault;
    }
  }

  @override
  Future<CategoriaModel> getCategoriaById(String id) async {
    try {
      final doc = await firestore.collection('categorias').doc(id).get();

      if (!doc.exists) {
        // Buscar en categorías predeterminadas
        final categoriaDefault = CategoriaModel.categoriasDefault
            .where((cat) => cat.id == id)
            .firstOrNull;
        
        if (categoriaDefault != null) {
          return categoriaDefault;
        }
        
        throw Exception('Categoría no encontrada');
      }

      return CategoriaModel.fromMap(doc.data()!, doc.id);
    } catch (e) {
      throw Exception('Error al obtener categoría: $e');
    }
  }

  @override
  Future<List<CategoriaModel>> getCategoriasByType(bool esIngreso) async {
    try {
      final querySnapshot = await firestore
          .collection('categorias')
          .where('esIngreso', isEqualTo: esIngreso)
          .orderBy('nombre')
          .get();

      final categorias = querySnapshot.docs
          .map((doc) => CategoriaModel.fromMap(doc.data(), doc.id))
          .toList();

      // Si no hay categorías en Firestore, filtrar las predeterminadas
      if (categorias.isEmpty) {
        return CategoriaModel.categoriasDefault
            .where((cat) => cat.esIngreso == esIngreso)
            .toList();
      }

      return categorias;
    } catch (e) {
      // En caso de error, devolver categorías predeterminadas filtradas
      return CategoriaModel.categoriasDefault
          .where((cat) => cat.esIngreso == esIngreso)
          .toList();
    }
  }

  @override
  Future<void> createCategoria(CategoriaModel categoria) async {
    try {
      if (categoria.id.isEmpty) {
        // Si no hay ID, dejar que Firestore genere uno automáticamente
        await firestore
            .collection('categorias')
            .add(categoria.toMap());
      } else {
        // Si hay ID, usar el ID proporcionado
        await firestore
            .collection('categorias')
            .doc(categoria.id)
            .set(categoria.toMap());
      }
    } catch (e) {
      throw Exception('Error al crear categoría: $e');
    }
  }

  @override
  Future<void> updateCategoria(CategoriaModel categoria) async {
    try {
      await firestore
          .collection('categorias')
          .doc(categoria.id)
          .update(categoria.toMap());
    } catch (e) {
      throw Exception('Error al actualizar categoría: $e');
    }
  }

  @override
  Future<void> deleteCategoria(String id) async {
    try {
      await firestore.collection('categorias').doc(id).delete();
    } catch (e) {
      throw Exception('Error al eliminar categoría: $e');
    }
  }
}