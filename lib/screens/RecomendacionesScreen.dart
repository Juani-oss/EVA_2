import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class RecomendacionesScreen extends StatelessWidget {
  const RecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recomendaciones")),
      body: Center(
        child: SizedBox(
          width: 350,
          child: _Formulario(context),
        ),
      ),
    );
  }
}

Widget _Formulario(BuildContext context) {
  final id = TextEditingController();
  final libro = TextEditingController();
  final genero = TextEditingController();

  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: id,
        decoration: InputDecoration(labelText: "ID de la recomendación"),
      ),
      TextField(
        controller: libro,
        decoration: InputDecoration(labelText: "Libro"),
      ),
      TextField(
        controller: genero,
        decoration: InputDecoration(labelText: "Género"),
      ),
      SizedBox(height: 16),
      FilledButton(
        onPressed: () => _guardar(context, id, libro, genero),
        child: Text("Guardar"),
      ),
    ],
  );
}

Future<void> _guardar(
  BuildContext context,
  TextEditingController id,
  TextEditingController libro,
  TextEditingController genero,
) async {
  if (id.text.isEmpty) return;
  final ref = FirebaseDatabase.instance.ref("recomendaciones/${id.text}");
  await ref.set({
    "libro": libro.text,
    "genero": genero.text,
  });
}
