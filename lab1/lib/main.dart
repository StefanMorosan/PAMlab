import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorConsumApp());
}

class CalculatorConsumApp extends StatelessWidget {
  const CalculatorConsumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator consum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const ConsumScreen(),
    );
  }
}

class ConsumScreen extends StatefulWidget {
  const ConsumScreen({super.key});

  @override
  State<ConsumScreen> createState() => _ConsumScreenState();
}

class _ConsumScreenState extends State<ConsumScreen> {
  final _distantaController = TextEditingController();
  final _combustibilController = TextEditingController();
  String _rezultat = '-';

  void _calculeaza() {
    // Acceptăm și virgula ca separator zecimal
    final distanta =
        double.tryParse(_distantaController.text.replaceAll(',', '.'));
    final combustibil =
        double.tryParse(_combustibilController.text.replaceAll(',', '.'));

    setState(() {
      if (distanta == null || combustibil == null || distanta <= 0) {
        _rezultat = 'Introduceți valori numerice valide (distanța > 0).';
      } else {
        final consum = combustibil / distanta * 100;
        _rezultat = 'Consum mediu: ${consum.toStringAsFixed(2)} l/100 km';
      }
    });
  }

  @override
  void dispose() {
    _distantaController.dispose();
    _combustibilController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consum combustibil')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _distantaController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Distanța parcursă (km)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _combustibilController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Combustibil consumat (litri)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculeaza,
              child: const Text('Calculează'),
            ),
            const SizedBox(height: 32),
            Text(
              _rezultat,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}
