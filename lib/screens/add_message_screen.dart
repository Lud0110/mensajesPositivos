import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';

class AddMessageScreen extends StatefulWidget {
  const AddMessageScreen({Key? key}) : super(key: key);

  @override
  _AddMessageScreenState createState() => _AddMessageScreenState();
}

class _AddMessageScreenState extends State<AddMessageScreen> {
  final _contentController = TextEditingController();
  final _authorController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _saveMessage() async {
    final content = _contentController.text.trim();
    final author = _authorController.text.trim();

    if (content.isEmpty || author.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos')),
      );
      return;
    }

    final user = _auth.currentUser;
    if (user != null) {
      await _firestoreService.addMessage(user.uid, content, autor: author);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mensaje guardado')),
      );

      _contentController.clear();
      _authorController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Mensaje')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _authorController,
              decoration: const InputDecoration(labelText: 'Autor'),
            ),
            TextField(
              controller: _contentController,
              decoration: const InputDecoration(labelText: 'Mensaje'),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveMessage,
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
