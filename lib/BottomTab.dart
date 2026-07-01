import 'package:evaluacio_2/screens/RecomendacionesScreen.dart';
import 'package:evaluacio_2/screens/ListaLibrosScreen.dart' show Cuerpo;
import 'package:evaluacio_2/screens/LeerRecomendacionesScreen.dart';
import 'package:flutter/material.dart';

class BottomTab extends StatefulWidget {
  const BottomTab({super.key});

  @override
  State<BottomTab> createState() => _BottomTabState();
}

class _BottomTabState extends State<BottomTab> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    RecomendacionesScreen(),
    LeerRecomendacionesScreen(),
    Cuerpo(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.recommend),
            label: "Recomendaciones",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Leer",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Lista de libros",
          ),
        ],
      ),
    );
  }
}
