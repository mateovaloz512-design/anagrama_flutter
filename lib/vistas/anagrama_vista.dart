import 'package:flutter/material.dart';


class AnagramaVista extends StatefulWidget {
  const AnagramaVista({super.key});

  @override
  State<AnagramaVista> createState() => _AnagramaVistaState();
}

class _AnagramaVistaState extends State<AnagramaVista> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _resultado = "";

  /// Normaliza el texto: quita espacios, signos y pone todo en minúscula
  String _normalizar(String texto) {
    final soloLetras = texto
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-záéíóúüñ]'), ''); // solo letras
    final letrasOrdenadas = soloLetras.split('')..sort();
    return letrasOrdenadas.join();
  }

  void _verificarAnagrama() {
    final palabra1 = _normalizar(_controller1.text);
    final palabra2 = _normalizar(_controller2.text);

    setState(() {
      if (palabra1.isEmpty || palabra2.isEmpty) {
        _resultado = "⚠️ Ingresa ambas frases";
      } else if (palabra1 == palabra2) {
        _resultado = "✅ Son anagramas";
      } else {
        _resultado = "❌ No son anagramas";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verificador de Anagramas"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller1,
              decoration: const InputDecoration(
                labelText: "Primera palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller2,
              decoration: const InputDecoration(
                labelText: "Segunda palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _verificarAnagrama,
              child: const Text("Verificar"),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                _resultado,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
