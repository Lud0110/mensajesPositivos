import 'package:flutter/material.dart';

class ResponsiveWrapper extends StatelessWidget {
  final Widget child;

  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;

    if (shortestSide < 300) {
      // Smartwatch
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: SizedBox(
                width: 150,
                child: child,
              ),
            ),
          ),
        ),
      );
    } else if (shortestSide > 600) {
      // Smart TV o tablet
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Container(
              width: 800,
              padding: const EdgeInsets.all(32),
              child: child,
            ),
          ),
        ),
      );
    } else {
      // Teléfono móvil
      return Scaffold(
        body: SafeArea(child: child),
      );
    }
  }
}
