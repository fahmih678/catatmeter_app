import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../core/api.dart';

class RecordListScreen extends StatefulWidget {
  const RecordListScreen({super.key});

  @override
  State<RecordListScreen> createState() => _RecordListScreenState();
}

class _RecordListScreenState extends State<RecordListScreen> {
  List records = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchRecords();
  }

  Future<void> fetchRecords() async {
    try {
      final response = await http.get(Uri.parse(ApiConfig.records));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          records = data['data'] ?? data;
          loading = false;
        });
      } else {
        throw Exception('Gagal memuat data');
      }
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (records.isEmpty) {
      return const Center(child: Text("Belum ada catatan meter"));
    }

    return RefreshIndicator(
      onRefresh: fetchRecords,
      child: ListView.builder(
        itemCount: records.length,
        itemBuilder: (context, index) {
          final record = records[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: record['photo_url'] != null
                  ? Image.network(
                      record['photo_url'],
                      width: 50,
                      fit: BoxFit.cover,
                    )
                  : const Icon(Icons.image_not_supported),
              title: Text(record['customer_name'] ?? 'Tanpa Nama'),
              subtitle: Text('Meter: ${record['meter_value']}'),
              trailing: Text(record['record_date'] ?? ''),
            ),
          );
        },
      ),
    );
  }
}
