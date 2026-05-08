import 'package:flutter/material.dart';
import 'pages/home_page.dart'; // Jika folder sudah diganti jadi 'pages'

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum 4 Navigation & API',
      theme: ThemeData(
        // Menggunakan colorScheme agar lebih kompatibel dengan Material 3
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Menghapus 'const' di sini untuk menghindari error "Not a constant expression"
      // karena HomePage berada di file yang berbeda yang sedang bermasalah jalurnya
      home: HomePage(), 
    );
  }
}