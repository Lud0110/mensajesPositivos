import 'package:flutter/material.dart';
import 'home_screen.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth < 600) {
      return HomeScreen(); // Celulares
    } else if (screenWidth < 1100) {
      return HomeScreen(); // Puedes personalizarlo para tabletas
    } else {
      return HomeScreen(); // Puedes personalizarlo para smart TV
    }
  }
}
