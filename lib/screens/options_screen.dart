import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/auth_service.dart';

class OptionsScreen extends StatelessWidget {
  const OptionsScreen({super.key});

  void _logout(BuildContext context) async {
    await AuthService().logout();
    Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallDevice = screenWidth < 300;
    final bool isLargeDevice = screenWidth > 800;

    double fontSize = isSmallDevice ? 14.0 : (isLargeDevice ? 28.0 : 18.0);
    double padding = isSmallDevice ? 8.0 : (isLargeDevice ? 32.0 : 16.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Opciones'),
      ),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.home),
              title: Text('Inicio', style: TextStyle(fontSize: fontSize)),
              onTap: () => Navigator.pushReplacementNamed(context, '/home'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text('Perfil', style: TextStyle(fontSize: fontSize)),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Función de perfil aún no disponible')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.timer),
              title: Text('Tiempo de los mensajes', style: TextStyle(fontSize: fontSize)),
              onTap: () {
                Navigator.pushNamed(context, '/messageTimer');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text('Cerrar sesión', style: TextStyle(fontSize: fontSize)),
              onTap: () => _logout(context),
            ),
          ],
        ),
      ),
    );
  }
}
