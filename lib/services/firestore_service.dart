import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Agregar mensaje a la subcolección del usuario
  Future<void> addMessage(String userId, String contenido, {required String autor}) async {
    await _db.collection('usuarios')
      .doc(userId)
      .collection('mensajes')
      .add({
        'contenido': contenido,
        'autor': autor,
        'timestamp': FieldValue.serverTimestamp(),
      });
  }

  // Obtener todos los mensajes del usuario actual
  Future<List<Map<String, dynamic>>> getMessagesForUser(String userId) async {
    final querySnapshot = await _db.collection('usuarios')
      .doc(userId)
      .collection('mensajes')
      .orderBy('timestamp', descending: true)
      .get();

    return querySnapshot.docs.map((doc) {
      final data = doc.data();
      return {
        'id': doc.id,
        'contenido': data['contenido'] ?? '',
        'autor': data['autor'] ?? '',
      };
    }).toList();
  }

  // Actualizar mensaje
  Future<void> updateMessage(String userId, String docId, String nuevoContenido, String nuevoAutor) async {
    await _db.collection('usuarios')
      .doc(userId)
      .collection('mensajes')
      .doc(docId)
      .update({
        'contenido': nuevoContenido,
        'autor': nuevoAutor,
      });
  }

  // Eliminar mensaje
  Future<void> deleteMessage(String userId, String docId) async {
    await _db.collection('usuarios')
      .doc(userId)
      .collection('mensajes')
      .doc(docId)
      .delete();
  }
}
