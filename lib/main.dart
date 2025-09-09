import 'package:flutter/material.dart';
import 'vistas/anagrama_vista.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Verificador de Anagramas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AnagramaVista(),
    );
  }
}
