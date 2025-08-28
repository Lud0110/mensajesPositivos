import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  final AuthService _authService = AuthService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallDevice = screenWidth < 300;
    final bool isLargeDevice = screenWidth > 800;

    double fontSize = isSmallDevice ? 14.0 : (isLargeDevice ? 28.0 : 18.0);
    double buttonFontSize = isSmallDevice ? 12.0 : (isLargeDevice ? 24.0 : 16.0);
    double padding = isSmallDevice ? 8.0 : (isLargeDevice ? 32.0 : 16.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
      ),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<String?>(
              future: _authService.getCurrentUserEmail(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                final email = snapshot.data ?? 'Usuario';
                return Text(
                  'Bienvenido, $email',
                  style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: Text('Agregar mensaje', style: TextStyle(fontSize: buttonFontSize)),
              onPressed: () => Navigator.pushNamed(context, '/addMessage'),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: Text('Opciones', style: TextStyle(fontSize: buttonFontSize)),
              onPressed: () => Navigator.pushNamed(context, '/options'),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: Text('Editar mensajes', style: TextStyle(fontSize: buttonFontSize)),
              onPressed: () => Navigator.pushNamed(context, '/editMessages'),
            ),
          ],
        ),
      ),
    );
  }
}
