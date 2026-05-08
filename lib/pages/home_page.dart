import 'package:flutter/material.dart';
import 'form_page.dart';
import 'api_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // PERBAIKAN: Nama parameter yang benar adalah appBar (tanpa awalan app_)
      appBar: AppBar(
        title: const Text("Menu Utama"),
        backgroundColor: Colors.blue.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Implementasi GestureDetector pada sebuah Card
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Kamu menekan banner!")),
                );
              },
              child: Card(
                color: Colors.blue.shade100,
                child: const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    "Selamat Datang di Pengisian Formulir Mahasiswa",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Tombol Jenis 1: ElevatedButton
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FormPage()),
              ),
              icon: const Icon(Icons.edit),
              label: const Text("Isi Form Input"),
            ),
            
            const SizedBox(height: 10),
            
            // Tombol Jenis 2: OutlinedButton
            OutlinedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ApiPage()),
              ),
              icon: const Icon(Icons.cloud_download),
              label: const Text("Lihat Data API"),
            ),
          ],
        ),
      ),
    );
  }
}