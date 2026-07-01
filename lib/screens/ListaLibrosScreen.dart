import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de libros")),
      body: Column(
        children: [
          Flexible(child: _ListaExt(context)),
        ],
      ),
    );
  }
}

Future<List> _leerURL(String url) async {
  final respuesta = await http.get(Uri.parse(url));
  return json.decode(respuesta.body)["libros"];
}

Widget _ListaExt(BuildContext context) {
  const url = "https://jritsqmet.github.io/web-api/libros.json";
  return FutureBuilder(
    future: _leerURL(url),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final libro = data[index];
            return ListTile(
              leading: Image.network(
                libro["detalles"]["imagen_portada"],
                width: 70,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(Icons.book),
              ),
              title: Text(libro["titulo"]),
              subtitle: Text(libro["género"]),
              onTap: () => _verDetalle(context, libro),
            );
          },
        );
      } else {
        return Center(child: CircularProgressIndicator());
      }
    },
  );
}

void _verDetalle(BuildContext context, libro) {
  final autor = libro["autor"];
  final detalles = libro["detalles"];

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(libro["titulo"]),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              detalles["imagen_portada"],
              errorBuilder: (_, __, ___) => Icon(Icons.book),
            ),
            SizedBox(height: 8),
            Text("Editorial:"),
            Text(detalles["editorial"]),
            Text("Año:"),
            Text(libro["año"].toString()),
            Text("Páginas:"),
            Text(detalles["páginas"].toString()),
            Text("Descripción:"),
            Text(libro["descripción"]),
            Text("Autor:"),
            Text(autor["nombre"]),
            Text("Nacionalidad:"),
            Text(autor["nacionalidad"]),
            Text("Año de nacimiento:"),
            Text(autor["año_nacimiento"].toString()),
            Text("Año de muerte:"),
            Text(autor["año_muerte"].toString()),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cerrar"),
        ),
      ],
    ),
  );
}
