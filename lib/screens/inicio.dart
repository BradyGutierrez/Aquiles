import 'package:flutter/material.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  int calorias = 0;
  int pasos = 0;
  final TextEditingController controladorCalorias = TextEditingController();
  final TextEditingController controladorPasos = TextEditingController();

  void agregarCalorias() {
    setState(() {
      final texto = controladorCalorias.text;
      final int numero = int.tryParse(texto) ?? 0;
      calorias += numero;
      controladorCalorias.clear();
    });
  }

  void agregarPasos() {
    setState(() {
      final texto = controladorPasos.text;
      final int numero = int.tryParse(texto) ?? 0;
      pasos += numero;
      controladorPasos.clear();
    });
  }

  @override
  void dispose() {
    controladorCalorias.dispose();
    controladorPasos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mi App de Calorías")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Anota tus calorias del dia",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text("Calorías: $calorias", style: const TextStyle(fontSize: 30)),
            const SizedBox(height: 20),
            TextField(
              controller: controladorCalorias,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Escribe calorías",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: agregarCalorias,
              child: const Text("Agregar"),
            ),
            Text("Pasos: $pasos", style: const TextStyle(fontSize: 30)),
            const SizedBox(height: 20),

            TextField(
              controller: controladorPasos,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Escribe pasos",
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: agregarPasos,
              child: const Text("Agregar pasos"),
            ),
          ],
        ),
      ),
    );
  }
}
