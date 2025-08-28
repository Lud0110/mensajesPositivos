import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessageService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> addMessage(String content) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("Usuario no autenticado");

    await _firestore.collection('messages').add({
      'content': content,
      'userId': user.uid,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
