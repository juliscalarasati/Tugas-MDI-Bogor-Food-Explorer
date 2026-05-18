import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Buat Log Out
import 'quiz_screen.dart';
import 'lessons_screen.dart';
// import 'map_screen.dart'; // Udah gak dipake di sini karena navigasi dipindah ke file Main
import 'welcome_screen.dart'; // Buat balik ke layar awal pas Log Out

// ============================================================================
// DATABASE MINI: Tempat lo nambahin 100-200 makanan Bogor
// ============================================================================
class FoodItem {
  final String name;
  final String desc;
  final String imageUrl;
  final String rating;
  final List<String> tags;
  final String category;

  FoodItem({required this.name, required this.desc, required this.imageUrl, required this.rating, required this.tags, required this.category});
}

final List<FoodItem> bogorDatabase = [
  // HEAVY MEALS
  FoodItem(name: 'Soto Kuning', desc: 'Rich turmeric beef soup, a local favorite.', imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&w=800&q=80', rating: '4.8', tags: ['Savoury', 'Soup'], category: 'Heavy Meals'),
  FoodItem(name: 'Doclang', desc: 'Steamed rice cake with rich peanut sauce.', imageUrl: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80', rating: '4.6', tags: ['Peanut', 'Traditional'], category: 'Heavy Meals'),
  FoodItem(name: 'Soto Mie Bogor', desc: 'Beef tendon soup with yellow noodles.', imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80', rating: '4.9', tags: ['Soup', 'Beef'], category: 'Heavy Meals'),
  FoodItem(name: 'Toge Goreng', desc: 'Boiled bean sprouts with tauco (fermented soy) sauce.', imageUrl: 'https://images.unsplash.com/photo-1626804475297-41609ea064eb?auto=format&fit=crop&w=800&q=80', rating: '4.5', tags: ['Vegan', 'Savoury'], category: 'Heavy Meals'),
  FoodItem(name: 'Laksa Bogor', desc: 'Yellow coconut milk soup with oncom.', imageUrl: 'https://images.unsplash.com/photo-1605335805569-808168ac4ce2?auto=format&fit=crop&w=800&q=80', rating: '4.7', tags: ['Spicy', 'Coconut'], category: 'Heavy Meals'),
  FoodItem(name: 'Cungkring', desc: 'Beef trotters and lips served with peanut sauce.', imageUrl: 'https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=800&q=80', rating: '4.4', tags: ['Street Food', 'Beef'], category: 'Heavy Meals'),
  FoodItem(name: 'Sop Buntut', desc: 'Legendary oxtail soup from Bogor.', imageUrl: 'https://images.unsplash.com/photo-1548943487-a2e4b43b5731?auto=format&fit=crop&w=800&q=80', rating: '4.9', tags: ['Premium', 'Soup'], category: 'Heavy Meals'),
  FoodItem(name: 'Nasi Timbel', desc: 'Rice wrapped in banana leaf with fried chicken and sambal.', imageUrl: 'https://images.unsplash.com/photo-1564834724105-918b73d1b9e0?auto=format&fit=crop&w=800&q=80', rating: '4.8', tags: ['Sunda', 'Spicy'], category: 'Heavy Meals'),

  // SNACKS
  FoodItem(name: 'Asinan Bogor', desc: 'Fresh fruit/veggie salad with spicy sweet soup.', imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=800&q=80', rating: '4.9', tags: ['Fresh', 'Spicy'], category: 'Snacks'),
  FoodItem(name: 'Roti Unyil', desc: 'Bite-sized breads with various sweet and savory fillings.', imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80', rating: '4.8', tags: ['Bakery', 'Sweet'], category: 'Snacks'),
  FoodItem(name: 'Lapis Talas', desc: 'Taro layered sponge cake topped with cheese.', imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80', rating: '4.9', tags: ['Cake', 'Souvenir'], category: 'Snacks'),
  FoodItem(name: 'Macaroni Panggang', desc: 'Baked macaroni with burnt cheese on top.', imageUrl: 'https://images.unsplash.com/photo-1621223403360-64299c2ea2c0?auto=format&fit=crop&w=800&q=80', rating: '4.7', tags: ['Western', 'Cheese'], category: 'Snacks'),
  FoodItem(name: 'Bika Bogor', desc: 'Taro-based chewy baked cake.', imageUrl: 'https://images.unsplash.com/photo-1557310717-d6bea9f36682?auto=format&fit=crop&w=800&q=80', rating: '4.5', tags: ['Snack', 'Taro'], category: 'Snacks'),
  FoodItem(name: 'Lumpia Basah', desc: 'Unfried spring roll with jicama and egg.', imageUrl: 'https://images.unsplash.com/photo-1541529086526-db283c563270?auto=format&fit=crop&w=800&q=80', rating: '4.6', tags: ['Street Food', 'Spicy'], category: 'Snacks'),
  FoodItem(name: 'Surabi Duren', desc: 'Traditional pancake topped with durian sauce.', imageUrl: 'https://images.unsplash.com/photo-1551024506-0baa2740d9ef?auto=format&fit=crop&w=800&q=80', rating: '4.7', tags: ['Sweet', 'Durian'], category: 'Snacks'),
  FoodItem(name: 'Kue Cubit', desc: 'Pinch cake, half-cooked is the best way to eat it.', imageUrl: 'https://images.unsplash.com/photo-1587314168485-3236d6710814?auto=format&fit=crop&w=800&q=80', rating: '4.5', tags: ['Street Food', 'Sweet'], category: 'Snacks'),

  // DRINKS
  FoodItem(name: 'Es Pala', desc: 'Refreshing nutmeg ice drink, unique to Bogor.', imageUrl: 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=800&q=80', rating: '4.6', tags: ['Cold', 'Fruity'], category: 'Drinks'),
  FoodItem(name: 'Bir Kotjok', desc: 'Traditional non-alcoholic ginger and cinnamon drink.', imageUrl: 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=800&q=80', rating: '4.7', tags: ['Herbal', 'Warm/Cold'], category: 'Drinks'),
  FoodItem(name: 'Es Sekoteng', desc: 'Ice mixed with pink pearls, avocado, and coconut.', imageUrl: 'https://images.unsplash.com/photo-1563805042-7684c8a9e9cb?auto=format&fit=crop&w=800&q=80', rating: '4.8', tags: ['Dessert', 'Cold'], category: 'Drinks'),
  FoodItem(name: 'Bajigur', desc: 'Warm coconut milk and palm sugar drink.', imageUrl: 'https://images.unsplash.com/photo-1595981267035-7b04d9b0bd29?auto=format&fit=crop&w=800&q=80', rating: '4.5', tags: ['Warm', 'Traditional'], category: 'Drinks'),
];


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  void _performSearch(String query) {
    if (query.trim().isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LessonsScreen(searchQuery: query.trim()),
        ),
      );
      _searchController.clear();
    }
  }

  // Fungsi Log Out (Ngehapus SharedPreferences)
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_email'); 
    await prefs.remove('saved_password');
    
    if (!mounted) return;
    // Pindah ke Welcome & hapus histori halaman
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      (route) => false,
    );
  }

  // Fungsi buat nampilin Dialog Profil User
  void _showProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('My Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
            ),
            const SizedBox(height: 16),
            Text('John Doe Foodie', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            Text('johndoe@email.com', style: GoogleFonts.poppins(color: Colors.grey[600])),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: GoogleFonts.poppins(color: Colors.green[800])),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ambil 5 makanan pertama dari database buat ditampilin di Featured
    final featuredFoods = bogorDatabase.take(5).toList();
    
    // Hitung jumlah menu per kategori dari database (biar angkanya otomatis)
    final heavyMealsCount = bogorDatabase.where((e) => e.category == 'Heavy Meals').length;
    final snacksCount = bogorDatabase.where((e) => e.category == 'Snacks').length;
    final drinksCount = bogorDatabase.where((e) => e.category == 'Drinks').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.restaurant_menu, color: Colors.green[700]),
            const SizedBox(width: 8),
            Text(
              'BogorFood Explorer',
              style: GoogleFonts.poppins(
                color: Colors.green[800],
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          // TOMBOL MENU PROFIL & LOGOUT
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'profile') {
                  _showProfile();
                } else if (value == 'logout') {
                  _logout();
                }
              },
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              itemBuilder: (BuildContext context) => [
                PopupMenuItem(
                  value: 'profile',
                  child: Row(children: [const Icon(Icons.person, color: Colors.black54), const SizedBox(width: 12), Text('My Profile', style: GoogleFonts.poppins())]),
                ),
                PopupMenuItem(
                  value: 'logout',
                  child: Row(children: [const Icon(Icons.logout, color: Colors.red), const SizedBox(width: 12), Text('Log Out', style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.w600))]),
                ),
              ],
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 10, offset: const Offset(0, 2)),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: _performSearch,
                  decoration: InputDecoration(
                    hintText: 'Find your favorite Bogor dish...',
                    hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
                    prefixIcon: GestureDetector(
                      onTap: () => _performSearch(_searchController.text),
                      child: Icon(Icons.search, color: Colors.green[300]),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 2. Featured Food Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Food',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonsScreen(filterCategory: 'All'))),
                    child: Text('See All', style: GoogleFonts.poppins(color: Colors.green[700], fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 3. Featured Food Horizontal List
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: featuredFoods.length,
                  itemBuilder: (context, index) {
                    final food = featuredFoods[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: _buildFoodCard(context, food.name, food.desc, food.imageUrl, food.rating, food.tags),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // 4. Explore Categories Header
              Text(
                'Explore Categories',
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 16),

              // 5. Explore Categories Grid 
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonsScreen(filterCategory: 'Heavy Meals'))),
                      child: Container(
                        height: 170,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: const Color(0xFF4CAF50), borderRadius: BorderRadius.circular(16)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.restaurant, color: Colors.white),
                            ),
                            const Spacer(),
                            Text('Heavy Meals', style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('$heavyMealsCount Items', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _buildSmallCategoryCard(context, 'Snacks', '$snacksCount items', Icons.bakery_dining, Colors.orange, 'Snacks'),
                        const SizedBox(height: 16),
                        _buildSmallCategoryCard(context, 'Drinks', '$drinksCount items', Icons.local_cafe, Colors.amber[700]!, 'Drinks'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 6. Quiz Banner
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.brown[700]!, Colors.brown[900]!], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ready for a Quiz?', style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text("Test your knowledge about Bogor's unique culinary heritage.", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizScreen())),
                            icon: const Icon(Icons.play_arrow, size: 16, color: Colors.white),
                            label: Text('Start Now', style: GoogleFonts.poppins(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange[800],
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.quiz, size: 60, color: Colors.white38),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // PERHATIKAN: Udah GA ADA LAGI bottomNavigationBar di sini!
    );
  }

  Widget _buildFoodCard(BuildContext context, String title, String desc, String imageUrl, String rating, List<String> tags) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LessonsScreen(filterCategory: 'All'))),
      child: Container(
        width: 220, // Ini di-lock biar gak melar
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 2, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    imageUrl, 
                    height: 140, 
                    width: double.infinity, 
                    fit: BoxFit.cover,
                    // Ini penangkal blank putih kalau di-run di Web!
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 140,
                        color: Colors.grey[200],
                        child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(rating, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(desc, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 12),
                  Row(
                    children: tags.map((tag) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
                        child: Text(tag, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey[700])),
                      ),
                    )).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallCategoryCard(BuildContext context, String title, String subtitle, IconData icon, Color color, String targetCategory) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LessonsScreen(filterCategory: targetCategory))),
      child: Container(
        height: 77,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                Text(subtitle, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}