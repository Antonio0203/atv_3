import 'package:flutter/material.dart';

void main() {
  runApp(const ListasComunsApp());
}

class ListasComunsApp extends StatelessWidget {
  const ListasComunsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elementos em Comum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListasComunsScreen(),
    );
  }
}

class ListasComunsScreen extends StatelessWidget {
  const ListasComunsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];
    List<int> b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13];

    // O Set (conjunto) serve para eliminar duplicatas e achar interseção
    Set<int> comuns = a.toSet().intersection(b.toSet());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Elementos em Comum'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lista A:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(a.join(', '), style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              'Lista B:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(b.join(', '), style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              'Elementos em comum (sem duplicatas):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              comuns.join(', '),
              style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }
}
