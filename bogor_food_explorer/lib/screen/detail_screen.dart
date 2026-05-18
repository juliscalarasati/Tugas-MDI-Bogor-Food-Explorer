import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, String> food;

  const DetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.green[800]), // Tombol back otomatis
        title: Text(
          food['name']!,
          style: TextStyle(color: Colors.green[800], fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Hero yang gede
            Image.network(
              food['image']!,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge Kategori
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      food['category']!,
                      style: TextStyle(
                        color: Colors.orange[800],
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Judul Makanan
                  Text(
                    food['name']!,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Subjudul
                  const Text(
                    'Sejarah & Penjelasan',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Teks Deskripsi
                  Text(
                    '${food['description']!} \n\nMakanan ini adalah salah satu primadona kuliner di Kota Bogor. Rasanya yang khas dan otentik membuatnya selalu dicari oleh wisatawan lokal maupun mancanegara yang berkunjung. \n\nBiasanya, resep ini diturunkan dari generasi ke generasi untuk menjaga kualitas dan cita rasa aslinya. Jangan lupa untuk mencobanya langsung saat kamu sedang jalan-jalan ke kota hujan ini ya!',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}