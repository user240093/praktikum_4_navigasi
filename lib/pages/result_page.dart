import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String nama; // Variabel untuk menampung data yang dikirim

  const ResultPage({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hasil Input")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Data yang berhasil dimasukkan:"),
            Text(nama, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Kembali ke Form"),
            )
          ],
        ),
      ),
    );
  }
}