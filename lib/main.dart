import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart'; // Asegúrate de que este archivo exista

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "TU_API_KEY",
        appId: "1:246819543481:web:8ecc269a853b2e131d7e68",
        messagingSenderId: "246819543481",
        projectId: "jaider",
      ),
    );
    runApp(const MyApp());
  } catch (e) {
    // Si falla, mostramos el error en pantalla para saber por qué
    runApp(MaterialApp(
        home: Scaffold(body: Center(child: Text("Error Firebase: $e")))));
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
