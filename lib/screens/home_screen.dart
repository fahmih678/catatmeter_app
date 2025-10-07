import 'package:flutter/material.dart';
import 'record_list_screen.dart';
import 'record_form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catat Meter')),
      body: Column(children: [Expanded(child: RecordListScreen())]),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RecordFormScreen()),
          );
          // refresh data setelah tambah
          (context as Element).reassemble();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
