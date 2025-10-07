import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../core/api.dart';

class RecordFormScreen extends StatefulWidget {
  const RecordFormScreen({super.key});

  @override
  State<RecordFormScreen> createState() => _RecordFormScreenState();
}

class _RecordFormScreenState extends State<RecordFormScreen> {
  final meterController = TextEditingController();
  final customerController = TextEditingController();
  File? imageFile;
  bool loading = false;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => imageFile = File(picked.path));
    }
  }

  Future<void> submitRecord() async {
    if (meterController.text.isEmpty || customerController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Isi semua data dulu")));
      return;
    }

    setState(() => loading = true);

    final request = http.MultipartRequest('POST', Uri.parse(ApiConfig.records));
    request.fields['customer_id'] = customerController.text;
    request.fields['meter_value'] = meterController.text;

    if (imageFile != null) {
      request.files.add(
        await http.MultipartFile.fromPath('photo', imageFile!.path),
      );
    }

    final response = await request.send();

    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Catatan berhasil disimpan")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal menyimpan catatan")));
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Catatan Meter")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: customerController,
              decoration: const InputDecoration(labelText: "ID Pelanggan"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: meterController,
              decoration: const InputDecoration(labelText: "Nilai Meter"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            imageFile != null
                ? Image.file(imageFile!, height: 200, fit: BoxFit.cover)
                : const Text("Belum ada foto"),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Ambil Foto"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : submitRecord,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
