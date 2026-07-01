import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class LeerRecomendacionesScreen extends StatelessWidget {
  const LeerRecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mis recomendaciones")),
      body: _lista(),
    );
  }
}

Future<List<dynamic>> _leerRecomendaciones() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('recomendaciones/').get();

  if (snapshot.exists) {
    return snapshot.children.map((child) {
      final data = Map.from(child.value as Map);
      return {
        'id': child.key,
        'libro': data['libro'],
        'genero': data['genero'],
      };
    }).toList();
  } else {
    return [];
  }
}

Widget _lista() {
  return FutureBuilder(
    future: _leerRecomendaciones(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return Center(child: CircularProgressIndicator());
      }
      if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return Center(child: Text("No hay recomendaciones"));
      }

      final data = snapshot.data!;

      return ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          return ListTile(
            title: Text(item['libro']),
            subtitle: Text(item['genero']),
            trailing: IconButton(
              onPressed: () => _eliminar(item['id']),
              icon: Icon(Icons.delete),
            ),
          );
        },
      );
    },
  );
}

Future<void> _eliminar(String id) async {
  final ref = FirebaseDatabase.instance.ref("recomendaciones/$id");
  await ref.remove();
}
