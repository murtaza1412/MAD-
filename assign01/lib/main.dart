import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Pyramid',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PyramidPage(),
    );
  }
}

class PyramidPage extends StatefulWidget {
  const PyramidPage({super.key});

  @override
  State<PyramidPage> createState() => _PyramidPageState();
}

class _PyramidPageState extends State<PyramidPage> {
  final TextEditingController _nController = TextEditingController();
  String _pattern = "";

  void _generatePattern() {
    int n = int.tryParse(_nController.text) ?? 0;
    StringBuffer buffer = StringBuffer();

    for (int i = 1; i <= n; i++) {
      for (int j = 1; j <= i; j++) {
        buffer.write("$j ");
      }
      buffer.writeln(); // move to next line
    }

    setState(() {
      _pattern = buffer.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Number Pyramid")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter a number (n)",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generatePattern,
              child: const Text("Generate Pyramid"),
            ),
            const SizedBox(height: 20),
            Text(
              _pattern,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
