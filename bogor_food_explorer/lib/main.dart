import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import semua halaman yang udah dipisah
import 'screen/welcome_screen.dart';
import 'screen/home_screen.dart';
import 'screen/lessons_screen.dart';
import 'screen/quiz_screen.dart';
import 'screen/map_screen.dart';

void main() {
  runApp(const BogorFoodApp());
}

class BogorFoodApp extends StatelessWidget {
  const BogorFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BogorFood Explorer',
      debugShowCheckedModeBanner: false,
     theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        // INI TAMBAHANNYA: Mengubah font seluruh aplikasi jadi Poppins
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      // Diatur ke WelcomeScreen supaya halaman ini yang muncul pertama kali pas aplikasi dibuka
      home: const WelcomeScreen(),
    );
  }
}

// ==========================================
// BOTTOM NAVIGATION BAR
// ==========================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  // Daftar halaman yang dipanggil dari folder screens
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    LessonsScreen(),
    QuizScreen(),
    MapScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Lessons'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz_rounded), label: 'Quiz'),
          BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Map'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[700],
        unselectedItemColor: Colors.grey[500],
        backgroundColor: Colors.white,
        onTap: _onItemTapped,
      ),
    );
  }
}