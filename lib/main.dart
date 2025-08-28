import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/screens/edit_messages_screen.dart';
import 'package:flutter_application_1/screens/message_timer_screen.dart';
import 'firebase_options.dart'; // generado por flutterfire

import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/add_message_screen.dart';
import 'screens/options_screen.dart';
import 'screens/responsive_home.dart'; // <-- Importamos la nueva pantalla

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(PositiveMessagesApp());
}

class PositiveMessagesApp extends StatelessWidget {
  PositiveMessagesApp({super.key}); // quitamos const porque hay datos dinámicos

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mensajes Positivos',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final screenWidth = MediaQuery.of(context).size.width;

        if (screenWidth < 300) {
          // smartwatch
          return Theme(
            data: ThemeData(
              textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 10)),
              visualDensity: VisualDensity.compact,
            ),
            child: child!,
          );
        } else if (screenWidth > 1000) {
          // smart TV
          return Theme(
            data: ThemeData(
              textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 24)),
            ),
            child: child!,
          );
        } else {
          // celular por defecto
          return child!;
        }
      },
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const ResponsiveHome(), // <-- Ahora usamos ResponsiveHome
        '/addMessage': (_) => AddMessageScreen(),
        '/options': (_) => OptionsScreen(),
        '/editMessages': (_) => EditMessagesScreen(),
        '/messageTimer': (_) => MessageTimerScreen(),
      },
    );
  }
}
