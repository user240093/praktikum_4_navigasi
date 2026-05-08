import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'result_page.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  bool _isLoading = false;

  Future<void> simpanKeMockApi(String nama) async {
    setState(() => _isLoading = true);
    
    // URL Endpoint sesuai MockAPI kamu
    const String url = "https://69fdcb3f30ad0a6fd1c17c57.mockapi.io/users";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': nama}),
      );

      if (response.statusCode == 201) {
        if (!mounted) return;
        // Jika berhasil, pindah ke halaman hasil
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ResultPage(nama: nama)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menyimpan: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Mahasiswa")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Lengkap",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.isEmpty) ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 20),
              _isLoading 
                ? const CircularProgressIndicator() 
                : ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        simpanKeMockApi(_namaController.text);
                      }
                    },
                    child: const Text("Simpan ke Cloud"),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}