import 'package:flutter/material.dart';
import 'dart:math';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  _KalkulatorPageState createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final TextEditingController _a = TextEditingController();
  final TextEditingController _b = TextEditingController();
  double hasil = 0;

  void hitung(String operasi) {
    double x = double.tryParse(_a.text) ?? 0;
    double y = double.tryParse(_b.text) ?? 0;
    setState(() {
      switch (operasi) {
        case '+':
          hasil = x + y;
          break;
        case '-':
          hasil = x - y;
          break;
        case '*':
          hasil = x * y;
          break;
        case '/':
          hasil = y != 0 ? x / y : 0;
          break;
        case '√':
          hasil = sqrt(x);
          break;
        case '^2':
          hasil = pow(x, 2).toDouble();
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _a,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Angka 1"),
          ),
          TextField(
            controller: _b,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Angka 2"),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            children: [
              for (var op in ['+', '-', '*', '/', '^2', '√'])
                ElevatedButton(
                  onPressed: () => hitung(op),
                  child: Text(op),
                ),
              ElevatedButton(
                onPressed: () {
                  _a.clear();
                  _b.clear();
                  setState(() => hasil = 0);
                },
                child: const Text('C'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            "Hasil: $hasil",
            style: const TextStyle(fontSize: 22),
          ),
        ],
      ),
    );
  }
}
