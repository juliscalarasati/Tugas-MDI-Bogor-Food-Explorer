import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'dart:io'; // Untuk urus file lokal dari HP
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart'; // Package Galeri

// Pastikan file ini ada di project lo
import 'food_detail_screen.dart';

class HiddenGemsScreen extends StatefulWidget {
  const HiddenGemsScreen({super.key});

  @override
  State<HiddenGemsScreen> createState() => _HiddenGemsScreenState();
}

class _HiddenGemsScreenState extends State<HiddenGemsScreen> {
  String _searchQuery = '';
  String _selectedArea = 'All Areas';
  final Set<String> _savedGems = {};

  List<Map<String, dynamic>> _allGems = [];

  @override
  void initState() {
    super.initState();
    _loadGems();
  }

  Future<void> _loadGems() async {
    final prefs = await SharedPreferences.getInstance();
    final String? gemsString = prefs.getString('my_hidden_gems');

    if (gemsString != null) {
      setState(() {
        List<dynamic> decodedData = jsonDecode(gemsString);
        _allGems = decodedData.cast<Map<String, dynamic>>();
      });
    } else {
      setState(() {
        _allGems = [
          {
            'title': 'Cungkring Pak Jumat',
            'desc': '"A decades-old family recipe tucked away in a quiet alley near Suryakencana."',
            'area': 'Suryakencana',
            'fullAddress': 'Jl. Suryakencana, Central Bogor',
            'imageUrl': 'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&w=800&q=80',
            'rating': '4.9',
            'tagLabel': 'Hidden Gem',
            'googleMapsUrl': 'https://www.google.com/maps/search/?api=1&query=Cungkring+Pak+Jumat+Bogor',
            'isEditable': false
          },
          {
            'title': 'Doclang Pak Odik',
            'desc': '"Traditional ketupat with secret spice peanut sauce that locals queue for since 6 AM."',
            'area': 'Pasir Jaya',
            'fullAddress': 'Pasir Jaya, West Bogor',
            'imageUrl': 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80',
            'rating': '4.8',
            'tagLabel': 'Legendary',
            'googleMapsUrl': 'https://www.google.com/maps/search/?api=1&query=Doclang+Pak+Odik+Bogor',
            'isEditable': false
          },
          {
            'title': 'Sate Sumsum Pajajaran',
            'desc': '"Melt-in-your-mouth bone marrow satay, a rare find in the bustling street."',
            'area': 'Pajajaran',
            'fullAddress': 'Jl. Raya Pajajaran, Bogor',
            'imageUrl': 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80',
            'rating': '4.7',
            'tagLabel': 'Rare Find',
            'googleMapsUrl': 'https://www.google.com/maps/search/?api=1&query=Sate+Sumsum+Pajajaran+Bogor',
            'isEditable': false
          }
        ];
      });
    }

    final List<String>? savedBookmarks = prefs.getStringList('my_bookmarks');
    if (savedBookmarks != null) {
      setState(() {
        _savedGems.addAll(savedBookmarks);
      });
    }
  }

  Future<void> _saveGems() async {
    final prefs = await SharedPreferences.getInstance();
    String encodedData = jsonEncode(_allGems);
    await prefs.setString('my_hidden_gems', encodedData);
  }

  Future<void> _saveBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('my_bookmarks', _savedGems.toList());
  }

  Future<void> _openMap(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open map: $urlString')),
        );
      }
    }
  }

  void _toggleBookmark(String title) {
    setState(() {
      if (_savedGems.contains(title)) {
        _savedGems.remove(title);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Removed from Saved', style: GoogleFonts.poppins()),
            backgroundColor: Colors.red[400],
            duration: const Duration(seconds: 1),
          ),
        );
      } else {
        _savedGems.add(title);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added to Saved! 🔖', style: GoogleFonts.poppins()),
            backgroundColor: Colors.green[700],
            duration: const Duration(seconds: 1),
          ),
        );
      }
    });
    _saveBookmarks();
  }

  void _deleteGem(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Gem?', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to remove this gem from the list?', style: GoogleFonts.poppins()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: GoogleFonts.poppins(color: Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () async {
              setState(() {
                _savedGems.remove(_allGems[index]['title']);
                _allGems.removeAt(index);
              });
              await _saveGems();
              await _saveBookmarks();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Gem deleted. 🗑️', style: GoogleFonts.poppins()),
                    backgroundColor: Colors.red[600]
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[600]),
            child: Text('Delete', style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSubmitForm({Map<String, dynamic>? existingGem, int? indexToEdit}) {
    final isEdit = existingGem != null;

    final nameController = TextEditingController(text: isEdit ? existingGem['title'] : '');
    final locationController = TextEditingController(text: isEdit ? existingGem['fullAddress'] : '');
    final descController = TextEditingController(text: isEdit ? existingGem['desc'].replaceAll('"', '') : '');
    
    File? pickedImage;
    String? existingImageUrl = isEdit ? existingGem['imageUrl'] : null;

    if (isEdit && existingImageUrl != null && !existingImageUrl.startsWith('http')) {
      pickedImage = File(existingImageUrl);
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24, right: 24, top: 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50, height: 5,
                        decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(isEdit ? 'Edit Your Gem' : 'Submit a Hidden Gem', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green[800])),
                    const SizedBox(height: 8),
                    Text('Upload a photo from your gallery!', style: GoogleFonts.poppins(color: Colors.grey[600], fontSize: 14)),
                    const SizedBox(height: 24),

                    // KOTAK GAMBAR DARI GALERI
                    GestureDetector(
                      onTap: () async {
                        final ImagePicker picker = ImagePicker();
                        final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                        
                        if (image != null) {
                          setModalState(() {
                            pickedImage = File(image.path);
                            existingImageUrl = null;
                          });
                        }
                      },
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[300]!, width: 2, style: BorderStyle.solid),
                        ),
                        child: pickedImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(pickedImage!, fit: BoxFit.cover, width: double.infinity),
                              )
                            : (existingImageUrl != null && existingImageUrl!.startsWith('http'))
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(existingImageUrl!, fit: BoxFit.cover, width: double.infinity),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_a_photo, size: 40, color: Colors.grey[400]),
                                      const SizedBox(height: 8),
                                      Text('Tap to pick from Gallery', style: GoogleFonts.poppins(color: Colors.grey[500], fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Gem Name (e.g. Soto Mie Agih)',
                        labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: const Icon(Icons.restaurant),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    TextField(
                      controller: locationController,
                      decoration: InputDecoration(
                        labelText: 'Neighborhood / Full Address',
                        labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: const Icon(Icons.location_on),
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextField(
                      controller: descController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Why is it a hidden gem?',
                        labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (nameController.text.isEmpty || locationController.text.isEmpty || descController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please fill all text fields!', style: GoogleFonts.poppins()), backgroundColor: Colors.red),
                            );
                            return;
                          }

                          // Tentukan gambar yang bakal disimpen (File Path / URL Default)
                          String finalImageUrl = 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=800&q=80';
                          if (pickedImage != null) {
                            finalImageUrl = pickedImage!.path; // Simpan path lokal HP
                          } else if (existingImageUrl != null) {
                            finalImageUrl = existingImageUrl!;
                          }

                          setState(() {
                            String queryUrl = 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(nameController.text + " " + locationController.text)}';

                            if (isEdit && indexToEdit != null) {
                              if (_savedGems.contains(_allGems[indexToEdit]['title'])) {
                                _savedGems.remove(_allGems[indexToEdit]['title']);
                                _savedGems.add(nameController.text);
                              }

                              _allGems[indexToEdit] = {
                                'title': nameController.text,
                                'desc': '"${descController.text}"',
                                'area': 'All Areas', 
                                'fullAddress': locationController.text,
                                'imageUrl': finalImageUrl, 
                                'rating': _allGems[indexToEdit]['rating'],
                                'tagLabel': 'Community Gem',
                                'googleMapsUrl': queryUrl,
                                'isEditable': true 
                              };
                            } else {
                              _allGems.add({
                                'title': nameController.text,
                                'desc': '"${descController.text}"',
                                'area': 'All Areas', 
                                'fullAddress': locationController.text,
                                'imageUrl': finalImageUrl, 
                                'rating': 'New',
                                'tagLabel': 'Community Gem',
                                'googleMapsUrl': queryUrl,
                                'isEditable': true 
                              });
                            }
                          });

                          await _saveGems();
                          await _saveBookmarks();

                          if (context.mounted) {
                            Navigator.pop(context); 
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(isEdit ? 'Gem updated! ✅' : 'Success! Your gem is now on the list 🎉', style: GoogleFonts.poppins()),
                                backgroundColor: Colors.green[800],
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[800],
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(isEdit ? 'Save Changes' : 'Submit to Community', style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> displayedGems = _allGems.where((gem) {
      final matchesSearch = gem['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                            gem['desc']!.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesArea = _selectedArea == 'All Areas' || gem['area'] == _selectedArea;
      
      return matchesSearch && matchesArea;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('BogorFood Explorer', style: GoogleFonts.poppins(color: Colors.green[800], fontWeight: FontWeight.bold)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(radius: 16, backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hidden Gems', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                Icon(Icons.stars, color: Colors.amber[600], size: 28),
              ],
            ),
            const SizedBox(height: 8),
            Text("Discover Bogor's best-kept secrets, from quiet alleys to family legends.", style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 14)),
            const SizedBox(height: 16),

            TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search neighborhoods or food...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true, fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[300]!)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[300]!)),
              ),
            ),
            const SizedBox(height: 16),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildInteractiveChip('All Areas'),
                  _buildInteractiveChip('Suryakencana'),
                  _buildInteractiveChip('Pajajaran'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            displayedGems.isEmpty
                ? Center(child: Padding(padding: const EdgeInsets.all(32.0), child: Column(children: [Icon(Icons.map_outlined, size: 64, color: Colors.grey[300]), const SizedBox(height: 16), Text("No hidden gems found here.", style: GoogleFonts.poppins(color: Colors.grey[600]))])))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: displayedGems.length,
                    itemBuilder: (context, index) {
                      final gem = displayedGems[index];
                      final realIndex = _allGems.indexOf(gem);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: _buildHiddenGemCard(
                          gem: gem,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FoodDetailScreen(
                                  title: gem['title']!,
                                  imageUrl: gem['imageUrl']!,
                                  desc: gem['desc']!,
                                  address: gem['fullAddress']!,
                                ),
                              ),
                            );
                          },
                          onMapTap: () => _openMap(gem['googleMapsUrl']!),
                          onEditTap: gem['isEditable'] == true ? () => _showSubmitForm(existingGem: gem, indexToEdit: realIndex) : null,
                          onDeleteTap: gem['isEditable'] == true ? () => _deleteGem(realIndex) : null,
                        ),
                      );
                    },
                  ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.green[300]!, width: 1.5)),
              child: Column(
                children: [
                  CircleAvatar(backgroundColor: Colors.green[600], radius: 24, child: const Icon(Icons.add, color: Colors.white, size: 28)),
                  const SizedBox(height: 16),
                  Text('Know a secret spot?', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Share your favorite hidden culinary treasures with the community!', textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700])),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _showSubmitForm(),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green[800], padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: Text('Submit a Gem', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openMap('https://www.google.com/maps/search/?api=1&query=Bogor+Culinary'),
        backgroundColor: Colors.orange[600],
        child: const Icon(Icons.map_outlined, color: Colors.white),
      ),
    );
  }

  Widget _buildInteractiveChip(String areaName) {
    bool isSelected = _selectedArea == areaName;
    return GestureDetector(
      onTap: () => setState(() => _selectedArea = areaName),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange[200] : Colors.white,
          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey[300]!),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(areaName, style: GoogleFonts.poppins(color: isSelected ? Colors.brown[900] : Colors.grey[700], fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
      ),
    );
  }

  Widget _buildHiddenGemCard({required Map<String, dynamic> gem, required VoidCallback onTap, required VoidCallback onMapTap, VoidCallback? onEditTap, VoidCallback? onDeleteTap}) {
    bool isSaved = _savedGems.contains(gem['title']);
    bool isNetworkImage = gem['imageUrl']!.startsWith('http');

    return InkWell(
      onTap: onTap, 
      borderRadius: BorderRadius.circular(16), 
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: isNetworkImage 
                    ? Image.network(
                        gem['imageUrl']!, height: 160, width: double.infinity, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(height: 160, width: double.infinity, color: Colors.grey[300], child: const Icon(Icons.broken_image, size: 50, color: Colors.grey)),
                      )
                    : Image.file(
                        File(gem['imageUrl']!), height: 160, width: double.infinity, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(height: 160, width: double.infinity, color: Colors.grey[300], child: const Icon(Icons.broken_image, size: 50, color: Colors.grey)),
                      )
                ),
                Positioned(top: 12, left: 12, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.orange[600], borderRadius: BorderRadius.circular(8)), child: Row(children: [const Icon(Icons.diamond_outlined, color: Colors.white, size: 14), const SizedBox(width: 4), Text(gem['tagLabel']!, style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))]))),
                Positioned(top: 12, right: 12, child: GestureDetector(onTap: () => _toggleBookmark(gem['title']!), child: CircleAvatar(backgroundColor: Colors.white, radius: 18, child: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border, color: isSaved ? Colors.green[700] : Colors.grey[800], size: 20)))),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(gem['title']!, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), Row(children: [const Icon(Icons.star_outline, color: Colors.brown, size: 16), const SizedBox(width: 4), Text(gem['rating']!, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.brown))])]),
                  const SizedBox(height: 8),
                  Text(gem['desc']!, style: GoogleFonts.poppins(fontStyle: FontStyle.italic, color: Colors.grey[600], fontSize: 13)),
                  const SizedBox(height: 12),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Row(children: [const Icon(Icons.location_on_outlined, color: Colors.green, size: 16), const SizedBox(width: 4), Expanded(child: Text(gem['fullAddress']!, style: GoogleFonts.poppins(color: Colors.green[700], fontSize: 13), overflow: TextOverflow.ellipsis))])),
                      Row(
                        children: [
                          if (onDeleteTap != null) GestureDetector(onTap: onDeleteTap, child: Container(padding: const EdgeInsets.all(6), margin: const EdgeInsets.only(right: 8), decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(8)), child: Icon(Icons.delete_outline, color: Colors.red[800], size: 18))),
                          if (onEditTap != null) GestureDetector(onTap: onEditTap, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), margin: const EdgeInsets.only(right: 8), decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(8)), child: Row(children: [Icon(Icons.edit, color: Colors.orange[800], size: 14), const SizedBox(width: 4), Text('Edit', style: GoogleFonts.poppins(color: Colors.orange[800], fontSize: 12, fontWeight: FontWeight.w600))]))),
                          GestureDetector(onTap: onMapTap, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.blue[100]!)), child: Row(children: [Icon(Icons.directions, color: Colors.blue[700], size: 14), const SizedBox(width: 4), Text('Maps', style: GoogleFonts.poppins(color: Colors.blue[700], fontSize: 12, fontWeight: FontWeight.w600))]))),
                        ],
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}