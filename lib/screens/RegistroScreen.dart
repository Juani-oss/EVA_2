import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro")),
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
  final nick = TextEditingController();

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
      TextField(
        controller: nick,
        decoration: InputDecoration(labelText: "Nick"),
      ),
      SizedBox(height: 16),
      ElevatedButton.icon(
        onPressed: () => _registro(context, correo, contrasena),
        label: Text("Registro"),
        icon: Icon(Icons.person_add),
      ),
    ],
  );
}

Future<void> _registro(BuildContext context, TextEditingController correo,
    TextEditingController contrasena) async {
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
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
        title: Text(e.code),
        content: Text(e.message ?? ""),
      ),
    );
  } catch (_) {}
}
