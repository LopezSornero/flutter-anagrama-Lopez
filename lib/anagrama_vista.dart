import 'package:flutter/material.dart';

class AnagramaVista extends StatefulWidget {
  const AnagramaVista({super.key});

  @override
  State<AnagramaVista> createState() => _AnagramaVistaState();
}

class _AnagramaVistaState extends State<AnagramaVista> {
  final _txtPalabra1 = TextEditingController();
  final _txtPalabra2 = TextEditingController();
  String _resultado = "";

  void _verificarAnagrama() {
    String palabra1 = _limpiarTexto(_txtPalabra1.text);
    String palabra2 = _limpiarTexto(_txtPalabra2.text);

    setState(() {
      if (palabra1.isEmpty || palabra2.isEmpty) {
        _resultado = "Ingresa ambas palabras o frases.";
      } else if (_sonAnagramas(palabra1, palabra2)) {
        _resultado = "Son anagramas";
      } else {
        _resultado = "No son anagramas";
      }
    });
  }

  // Función para limpiar espacios, tildes y mayúsculas
  String _limpiarTexto(String texto) {
    return texto
        .toLowerCase()
        .replaceAll(
          RegExp(r'[^\wñ]'),
          '',
        ) // elimina todo excepto letras/números
        .replaceAll("á", "a")
        .replaceAll("é", "e")
        .replaceAll("í", "i")
        .replaceAll("ó", "o")
        .replaceAll("ú", "u")
        .replaceAll("ü", "u");
  }

  // Función para verificar si son anagramas
  bool _sonAnagramas(String a, String b) {
    if (a.length != b.length) return false;
    List<String> listaA = a.split('')..sort();
    List<String> listaB = b.split('')..sort();
    return listaA.join() == listaB.join();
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
          children: [
            TextField(
              controller: _txtPalabra1,
              decoration: const InputDecoration(
                labelText: "Primera palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _txtPalabra2,
              decoration: const InputDecoration(
                labelText: "Segunda palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _verificarAnagrama,
              child: const Text("Verificar"),
            ),
            const SizedBox(height: 16),
            Text(
              _resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
