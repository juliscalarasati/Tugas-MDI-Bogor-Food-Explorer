import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detail_screen.dart';
import 'hidden_gems_screen.dart';

class LessonsScreen extends StatelessWidget {
  final String filterCategory;
  final String searchQuery; // Tambahan parameter buat nangkap kata kunci pencarian

  const LessonsScreen({
    super.key, 
    this.filterCategory = 'All',
    this.searchQuery = '', // Defaultnya kosong
  }); 

  // Database makanan
  static const List<Map<String, String>> _foods = [
    {
      'name': 'Soto Kuning',
      'type': 'Heavy Meals',
      'category': 'Traditional Soup',
      'description': 'Soto khas Bogor dengan kuah santan kuning beraroma kunyit yang kuat. Biasanya berisi daging, babat, paru, atau kikil sapi.',
      'image': 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Doclang',
      'type': 'Heavy Meals',
      'category': 'Traditional Food',
      'description': 'Makanan legendaris Bogor berisi pesor (lontong), irisan tahu goreng, kentang, dan telur rebus yang disiram bumbu kacang kental.',
      'image': 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Toge Goreng',
      'type': 'Heavy Meals',
      'category': 'Noodle & Veggies',
      'description': 'Meski namanya "goreng", toge ini sebenarnya direbus! Disajikan dengan mie kuning, tahu, ketupat, dan disiram bumbu tauco yang khas.',
      'image': 'https://images.unsplash.com/photo-1552611052-33e04de081de?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Roti Unyil',
      'type': 'Snacks',
      'category': 'Snack / Pastry',
      'description': 'Roti berukuran mini (unyil) dengan puluhan varian rasa, mulai dari cokelat, keju, sosis, hingga jagung manis. Cocok banget buat oleh-oleh.',
      'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Asinan Bogor',
      'type': 'Snacks',
      'category': 'Salad / Appetizer',
      'description': 'Terdiri dari dua jenis: asinan buah dan asinan sayur. Disajikan dengan kuah pedas manis asam yang menyegarkan plus taburan kacang tanah.',
      'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Lapis Talas',
      'type': 'Snacks',
      'category': 'Dessert / Cake',
      'description': 'Kue lapis yang terbuat dari bahan dasar talas khas Bogor. Warnanya ungu cerah dengan taburan keju melimpah di atasnya.',
      'image': 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Es Pala',
      'type': 'Drinks',
      'category': 'Traditional Drink',
      'description': 'Minuman penyegar dahaga asli Bogor. Terbuat dari irisan buah pala segar, sirup gula, dan es batu. Rasanya manis, asam, dan semriwing.',
      'image': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Bir Kotjok',
      'type': 'Drinks',
      'category': 'Herbal Drink',
      'description': 'Jangan salah, ini 100% halal! Terbuat dari jahe merah, kayu manis, cengkeh, dan gula aren. Dikocok sampai berbuih mirip bir, sangat menghangatkan.',
      'image': 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // LOGIKA FILTER: Cek apakah user lagi nge-search atau milih kategori
    List<Map<String, String>> displayFoods = _foods;

    if (searchQuery.isNotEmpty) {
      // Filter kalau ada pencarian
      displayFoods = _foods.where((food) {
        final title = food['name']!.toLowerCase();
        final desc = food['description']!.toLowerCase();
        final query = searchQuery.toLowerCase();
        return title.contains(query) || desc.contains(query);
      }).toList();
    } else if (filterCategory != 'All') {
      // Filter kalau user ngeklik kategori
      displayFoods = _foods.where((food) => food['type'] == filterCategory).toList();
    }

    // Nentuin judul AppBar
    String appBarTitle = 'Culinary Lessons';
    if (searchQuery.isNotEmpty) {
      appBarTitle = 'Search: "$searchQuery"';
    } else if (filterCategory != 'All') {
      appBarTitle = filterCategory;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.green[800]),
        title: Text(
          appBarTitle,
          style: GoogleFonts.poppins(color: Colors.green[800], fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // BAGIAN BARU: DISCOVERY CARDS
            // (Muncul kalau lagi nggak nge-search)
            // ==========================================
            if (searchQuery.isEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  "Explore the authentic flavors of Bogor through our curated culinary library.",
                  style: GoogleFonts.poppins(color: Colors.grey[600], fontSize: 14),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildDiscoveryCard(
                        context,
                        title: "Culinary\nHeritage",
                        icon: Icons.history_edu_rounded,
                        color: const Color(0xFF8D6E63),
                        onTap: () {
                          // Nanti lo ganti kalau file CulinaryHeritageScreen udah ada
                          print("Ke Culinary Heritage"); 
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDiscoveryCard(
                        context,
                        title: "Hidden\nGems",
                        icon: Icons.map_rounded,
                        color: const Color(0xFF2E7D32),
                        onTap: () {
                          // Navigasi ke Hidden Gems Screen
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const HiddenGemsScreen()),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Divider(),
              ),
            ],

            // ==========================================
            // JUDUL LIST MAKANAN
            // ==========================================
            if (displayFoods.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  filterCategory == 'All' && searchQuery.isEmpty 
                      ? "Traditional Dishes" 
                      : "Results",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

            // ==========================================
            // LIST MAKANAN / KONDISI KOSONG
            // ==========================================
            displayFoods.isEmpty 
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text('Oops, no foods found!', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600])),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                shrinkWrap: true, // Wajib ditambahin karena masuk di dalam SingleChildScrollView
                physics: const NeverScrollableScrollPhysics(), // Biar nggak scroll ganda
                itemCount: displayFoods.length,
                itemBuilder: (context, index) {
                  final food = displayFoods[index];
                  return _buildFoodCard(context, food);
                },
              ),
            const SizedBox(height: 40), // Spacer bawah biar nggak terlalu mepet
          ],
        ),
      ),
    );
  }

  // WIDGET TAMBAHAN: Tombol Kotak (Heritage & Hidden Gems)
  Widget _buildDiscoveryCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            Text(title, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, height: 1.2)),
          ],
        ),
      ),
    );
  }

  // WIDGET ASLI LO: Kartu Makanan
  Widget _buildFoodCard(BuildContext context, Map<String, String> food) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              food['image']!,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    food['category']!,
                    style: GoogleFonts.poppins(
                      color: Colors.orange[800],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  food['name']!,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  food['description']!,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration: const Duration(milliseconds: 500),
                            pageBuilder: (context, animation, secondaryAnimation) => DetailScreen(food: food),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              var tween = Tween(begin: const Offset(1.0, 0.0), end: Offset.zero).chain(CurveTween(curve: Curves.easeOutQuart));
                              return SlideTransition(position: animation.drive(tween), child: child);
                            },
                          ),
                        );
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.green[700]),
                      child: Row(
                        children: [
                          Text('Read History', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward_ios, size: 14),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}