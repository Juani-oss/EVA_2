import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("NOMBRE: JUAN DIEGO ROMERO VALAREZO"),
            Text("USUARIO: juani"),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/login"),
              child: Text("Login"),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/registro"),
              child: Text("Registro"),
            ),
          ],
        ),
      ),
    );
  }
}
