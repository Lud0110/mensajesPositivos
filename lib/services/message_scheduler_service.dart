import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/services/notification_service.dart';

class MessageSchedulerService {
  Timer? _timer;
  List<String> _messages = [];
  int _interval = 60;

  Future<void> loadConfigAndStart() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Leer configuración desde Firebase
    final configDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('config')
        .doc('messageTimer')
        .get();

    if (!configDoc.exists) return;

    final data = configDoc.data()!;
    _messages = List<String>.from(data['selectedMessages'] ?? []);
    _interval = data['timeInterval'] ?? 60;

    // Si no hay mensajes, no iniciar
    if (_messages.isEmpty) return;

    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: _interval), (timer) {
      _sendRandomMessage();
    });
  }

  Future<void> _sendRandomMessage() async {
    if (_messages.isEmpty) return;

    final randomMessageId = _messages[Random().nextInt(_messages.length)];

    // Obtener texto del mensaje
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final msgDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('messages')
        .doc(randomMessageId)
        .get();

    if (!msgDoc.exists) return;

    final text = msgDoc['text'] ?? '';

    // Enviar notificación
    await NotificationService().showNotification("Mensaje Positivo", text);
  }

  void stop() {
    _timer?.cancel();
  }
}
