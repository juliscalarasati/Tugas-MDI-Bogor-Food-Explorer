import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';

class FoodDetailScreen extends StatefulWidget {
  final String title;
  final String imageUrl;
  final String desc;
  final String address;

  const FoodDetailScreen({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.desc,
    required this.address,
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  bool _isMastered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // CustomScrollView dipakai biar kita bisa bikin efek Sliver yang epic
      body: CustomScrollView(
        slivers: [
          // 1. Ini nih SliverAppBar yang bikin efek gambar mengecil pas di-scroll
          SliverAppBar(
            expandedHeight: 300.0, // Tinggi gambar pas full
            pinned: true, // Biar judulnya tetep nempel di atas pas di-scroll mentok
            backgroundColor: Colors.green[800],
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  shadows: [
                    const Shadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 2))
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                widget.imageUrl.startsWith('http')
                      ? Image.network(
                          widget.imageUrl,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(widget.imageUrl),
                          fit: BoxFit.cover,
                        ),
                  // Efek gradien hitam biar teks putihnya selalu kebaca
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Colors.black87, Colors.transparent],
                        stops: [0.0, 0.4],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Konten halamannya ada di dalam SliverToBoxAdapter
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Lokasi
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Text(widget.address, style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Tab Info: Sejarah Singkat
                  Text('The Story', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown[900])),
                  const SizedBox(height: 8),
                  Text(
                    widget.desc,
                    style: GoogleFonts.poppins(fontSize: 15, color: Colors.grey[800], height: 1.6, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Legend has it that this dish has been warming the hearts of Bogor locals for generations. It is a perfect blend of Sundanese heritage and local ingredients, making it an absolute must-try when you visit the Rain City.",
                    style: GoogleFonts.poppins(fontSize: 15, color: Colors.grey[800], height: 1.6),
                  ),
                  const SizedBox(height: 24),

                  // Ingredients (Bahan-bahan)
                  Text('Key Ingredients', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown[900])),
                  const SizedBox(height: 12),
                  _buildIngredientChip('Secret Spices'),
                  _buildIngredientChip('Local Herbs'),
                  _buildIngredientChip('Love & Passion'),
                  const SizedBox(height: 40),

                  // Tombol "Mark as Mastered" buat gamifikasi
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _isMastered = !_isMastered;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _isMastered ? 'Awesome! You mastered this dish! 🎓' : 'Unmarked as mastered.', 
                              style: GoogleFonts.poppins()
                            ),
                            backgroundColor: _isMastered ? Colors.orange[600] : Colors.grey[600],
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: Icon(_isMastered ? Icons.check_circle : Icons.school, color: Colors.white),
                      label: Text(
                        _isMastered ? 'Mastered!' : 'Mark as Mastered', 
                        style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isMastered ? Colors.orange[600] : Colors.green[800],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget kecil buat nampilin bahan makanan
  Widget _buildIngredientChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(Icons.check_box_outline_blank, color: Colors.green[600], size: 20),
          const SizedBox(width: 12),
          Text(label, style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[800])),
        ],
      ),
    );
  }
}