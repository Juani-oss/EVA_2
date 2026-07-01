import 'package:evaluacio_2/screens/WelcomeScreen.dart';
import 'package:evaluacio_2/screens/LoginScreen.dart';
import 'package:evaluacio_2/screens/RegistroScreen.dart';
import 'package:evaluacio_2/BottomTab.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:evaluacio_2/firebase_options.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const AppLibros());
}

class AppLibros extends StatelessWidget {
  const AppLibros({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => WelcomeScreen(),
        "/login": (context) => LoginScreen(),
        "/registro": (context) => RegistroScreen(),
        "/home": (context) => BottomTab(),
      },
    );
  }
}
