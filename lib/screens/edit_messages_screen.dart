import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';

class EditMessagesScreen extends StatefulWidget {
  const EditMessagesScreen({Key? key}) : super(key: key);

  @override
  _EditMessagesScreenState createState() => _EditMessagesScreenState();
}

class _EditMessagesScreenState extends State<EditMessagesScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  late Future<List<Map<String, dynamic>>> _userMessages;

  @override
  void initState() {
    super.initState();
    final user = _auth.currentUser;
    if (user != null) {
      _userMessages = _firestoreService.getMessagesForUser(user.uid);
    }
  }

  void _showEditDialog(String docId, String currentContent, String currentAuthor) {
    final contentController = TextEditingController(text: currentContent);
    final authorController = TextEditingController(text: currentAuthor);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Editar mensaje'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Contenido'),
              ),
              TextField(
                controller: authorController,
                decoration: const InputDecoration(labelText: 'Autor'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newContent = contentController.text.trim();
                final newAuthor = authorController.text.trim();

                if (newContent.isNotEmpty && newAuthor.isNotEmpty) {
                  final user = _auth.currentUser;
                  if (user != null) {
                    await _firestoreService.updateMessage(user.uid, docId, newContent, newAuthor);
                    setState(() {
                      _userMessages = _firestoreService.getMessagesForUser(user.uid);
                    });
                  }
                  Navigator.pop(context);
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void _deleteMessage(String docId) async {
    final user = _auth.currentUser;
    if (user != null) {
      await _firestoreService.deleteMessage(user.uid, docId);
      setState(() {
        _userMessages = _firestoreService.getMessagesForUser(user.uid);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Mensajes')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _userMessages,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar los mensajes'));
          }

          final messages = snapshot.data ?? [];

          if (messages.isEmpty) {
            return const Center(child: Text('No hay mensajes para editar'));
          }

          return ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];
              return ListTile(
                title: Text(message['contenido']),
                subtitle: Text('Autor: ${message['autor']}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showEditDialog(
                        message['id'],
                        message['contenido'],
                        message['autor'],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _deleteMessage(message['id']),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
