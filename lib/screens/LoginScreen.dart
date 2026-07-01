import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: SizedBox(
          width: 300,
          child: _Formulario(context),
        ),
      ),
    );
  }
}

Widget _Formulario(BuildContext context) {
  final correo = TextEditingController();
  final contrasena = TextEditingController();

  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: correo,
        decoration: InputDecoration(labelText: "Correo"),
        keyboardType: TextInputType.emailAddress,
      ),
      TextField(
        controller: contrasena,
        decoration: InputDecoration(labelText: "Contraseña"),
        obscureText: true,
      ),
      SizedBox(height: 16),
      ElevatedButton.icon(
        onPressed: () => _login(context, correo, contrasena),
        label: Text("Login"),
        icon: Icon(Icons.login),
      ),
    ],
  );
}

Future<void> _login(BuildContext context, TextEditingController correo,
    TextEditingController contrasena) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: correo.text,
      password: contrasena.text,
    );
    if (!context.mounted) return;
    Navigator.pushNamed(context, "/home");
  } on FirebaseAuthException catch (e) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Error"),
        content: Text(e.message ?? e.code),
      ),
    );
  }
}
