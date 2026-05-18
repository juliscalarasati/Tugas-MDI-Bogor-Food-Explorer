import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // --- Data 20 Pertanyaan Kuis ---
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Apa bahan dasar utama dari kuah Soto Kuning khas Bogor?',
      'options': ['Santan dan Kunyit', 'Kecap Manis', 'Kaldu Bening', 'Bumbu Kacang'],
      'answerIndex': 0,
    },
    {
      'question': 'Asinan Bogor biasanya dibagi menjadi dua jenis utama, yaitu...',
      'options': ['Asinan Kuah & Kering', 'Asinan Sayur & Buah', 'Asinan Daging & Ikan', 'Asinan Manis & Gurih'],
      'answerIndex': 1,
    },
    {
      'question': 'Bumbu khas yang bikin Toge Goreng Bogor rasanya unik dan otentik adalah?',
      'options': ['Saus Tiram', 'Petis Udang', 'Tauco', 'Kecap Asin'],
      'answerIndex': 2,
    },
    {
      'question': 'Jalan di Bogor yang paling terkenal sebagai surga kuliner (Chinatown-nya Bogor) adalah?',
      'options': ['Jl. Pajajaran', 'Jl. Sudirman', 'Jl. Suryakencana', 'Jl. Bangbarung'],
      'answerIndex': 2,
    },
    {
      'question': 'Apa bahan dasar pembuatan Lapis Sangkuriang yang menjadi oleh-oleh khas Bogor?',
      'options': ['Singkong', 'Talas', 'Ubi Cilembu', 'Ketan Hitam'],
      'answerIndex': 1,
    },
    {
      'question': 'Minuman legendaris "Bir Kotjok" khas Bogor terbuat dari apa?',
      'options': ['Fermentasi Beras', 'Air Nira', 'Jahe dan Rempah', 'Sari Buah Pala'],
      'answerIndex': 2,
    },
    {
      'question': 'Mie kuning bertekstur licin yang sering diburu warga Bogor saat takjil buka puasa disebut...',
      'options': ['Mie Lethek', 'Mie Sagu', 'Mie Kocok', 'Mie Glosor'],
      'answerIndex': 3,
    },
    {
      'question': 'Doclang biasanya disajikan dengan lontong khusus yang dibungkus menggunakan daun...',
      'options': ['Daun Pisang', 'Daun Patat', 'Daun Jati', 'Daun Kelapa'],
      'answerIndex': 1,
    },
    {
      'question': 'Cungkring adalah jajanan khas Bogor yang bahan utamanya terbuat dari...',
      'options': ['Kikil / Bibir Sapi', 'Usus Ayam', 'Daging Kambing', 'Tahu Sumedang'],
      'answerIndex': 0,
    },
    {
      'question': 'Es khas Bogor yang rasanya manis, asam, dan memberikan sensasi semriwing (segar) adalah...',
      'options': ['Es Doger', 'Es Pala', 'Es Goyobod', 'Es Cendol'],
      'answerIndex': 1,
    },
    {
      'question': 'Roti khas Bogor yang bentuknya sangat kecil dan memiliki puluhan varian rasa disebut...',
      'options': ['Roti Buaya', 'Roti Sisir', 'Roti Unyil', 'Roti Sobek'],
      'answerIndex': 2,
    },
    {
      'question': 'Lumpia Basah khas Bogor berbeda dengan lumpia Semarang. Isian utamanya adalah...',
      'options': ['Ayam dan Telur', 'Rebung dan Udang', 'Bengkuang dan Tauge', 'Mie dan Sayur'],
      'answerIndex': 2,
    },
    {
      'question': 'Makanan berkuah santan kuning yang dicampur dengan oncom dan bihun khas Bogor adalah...',
      'options': ['Laksa Bogor', 'Soto Mie', 'Karedok', 'Empal Gentong'],
      'answerIndex': 0,
    },
    {
      'question': 'Jajanan Asinan Jagung Bakar legendaris di Bogor biasanya berlokasi di daerah...',
      'options': ['Jambu Dua', 'Gang Aut', 'Air Mancur', 'Sempur'],
      'answerIndex': 1,
    },
    {
      'question': 'Olahan daging babi cincang yang digulung (akulturasi Tionghoa-Sunda) yang sangat terkenal di Suryakencana adalah...',
      'options': ['Siomay', 'Batagor', 'Ngo Hiang', 'Bakpao'],
      'answerIndex': 2,
    },
    {
      'question': 'Sate Sumsum legendaris di Bogor paling terkenal berada di jalan...',
      'options': ['Jl. Surya Kencana', 'Jl. Pajajaran', 'Jl. Pandu Raya', 'Jl. Tajur'],
      'answerIndex': 1,
    },
    {
      'question': 'Kue tradisional Bogor yang cara memasaknya dipanggang setengah matang hingga lumer di tengahnya adalah...',
      'options': ['Kue Cubit', 'Kue Rangi', 'Kue Pancong', 'Kue Ape'],
      'answerIndex': 0,
    },
    {
      'question': 'Macaroni Panggang (MP) adalah oleh-oleh kuliner modern Bogor yang ciri khasnya adalah...',
      'options': ['Super pedas', 'Keju kering yang melimpah', 'Berkuah kental', 'Manis legit'],
      'answerIndex': 1,
    },
    {
      'question': 'Es Sekoteng legendaris Boper (Bogor Permai) khas dengan tambahan buah...',
      'options': ['Durian', 'Alpukat', 'Nangka', 'Kelapa Muda'],
      'answerIndex': 1,
    },
    {
      'question': 'Ciri khas visual dari Lapis Talas Sangkuriang selain taburan kejunya adalah warnanya yang...',
      'options': ['Coklat Gelap', 'Kuning Cerah', 'Hijau Pandan', 'Ungu Terang'],
      'answerIndex': 3,
    },
  ];

  int _currentIndex = 0;
  int _score = 0;
  bool _isFinished = false;
  bool _hasAnswered = false;
  int? _selectedAnswerIndex;

  @override
  void initState() {
    super.initState();
    // ACAK SOAL SAAT HALAMAN PERTAMA KALI DIBUKA!
    _questions.shuffle();
  }

  // --- Fungsi buat ngecek jawaban ---
  void _answerQuestion(int selectedIndex) {
    if (_hasAnswered) return;

    setState(() {
      _hasAnswered = true;
      _selectedAnswerIndex = selectedIndex;

      // Cek bener atau salah
      if (selectedIndex == _questions[_currentIndex]['answerIndex']) {
        _score++;
      }
    });

    // Jeda 1.2 detik biar user liat jawaban bener/salah, baru ganti soal
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() {
          if (_currentIndex < _questions.length - 1) {
            _currentIndex++;
            _hasAnswered = false;
            _selectedAnswerIndex = null;
          } else {
            _isFinished = true; // Kuis selesai
          }
        });
      }
    });
  }

  // --- Fungsi buat ngulang kuis ---
  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _isFinished = false;
      _hasAnswered = false;
      _selectedAnswerIndex = null;
      // ACAK SOAL LAGI SETIAP KALI MENGULANG KUIS!
      _questions.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.green[800]),
        title: Text(
          'Culinary Quiz',
          style: GoogleFonts.poppins(color: Colors.green[800], fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _isFinished ? _buildResultView() : _buildQuizView(),
    );
  }

  // --- Tampilan Kuis Berjalan ---
  Widget _buildQuizView() {
    final int correctAnswerIndex = _questions[_currentIndex]['answerIndex'];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1}/${_questions.length}',
                style: GoogleFonts.poppins(color: Colors.grey[600], fontWeight: FontWeight.bold),
              ),
              Text(
                'Score: $_score',
                style: GoogleFonts.poppins(color: Colors.orange[700], fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (_currentIndex + 1) / _questions.length,
            backgroundColor: Colors.grey[200],
            color: Colors.green[700],
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 40),

          // Question Card
          Container(
            padding: const EdgeInsets.all(24),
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
            child: Text(
              _questions[_currentIndex]['question'],
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                height: 1.4,
                color: Colors.brown[900]
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),

          // Options List
          Expanded(
            child: ListView.builder(
              itemCount: _questions[_currentIndex]['options'].length,
              itemBuilder: (context, index) {
                // Logika Warna Tombol
                Color buttonColor = Colors.white;
                Color textColor = Colors.green[800]!;
                Color borderColor = Colors.grey[300]!;

                if (_hasAnswered) {
                  if (index == correctAnswerIndex) {
                    buttonColor = Colors.green[100]!;
                    borderColor = Colors.green[600]!;
                    textColor = Colors.green[800]!;
                  } else if (index == _selectedAnswerIndex && index != correctAnswerIndex) {
                    buttonColor = Colors.red[100]!;
                    borderColor = Colors.red[600]!;
                    textColor = Colors.red[800]!;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    child: ElevatedButton(
                      onPressed: () => _answerQuestion(index),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        foregroundColor: textColor,
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: borderColor, width: 2),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              _questions[_currentIndex]['options'][index],
                              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
                            ),
                          ),
                          if (_hasAnswered && index == correctAnswerIndex)
                            const Icon(Icons.check_circle, color: Colors.green)
                          else if (_hasAnswered && index == _selectedAnswerIndex && index != correctAnswerIndex)
                            const Icon(Icons.cancel, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Tampilan Hasil Akhir ---
  Widget _buildResultView() {
    String feedbackText;
    if (_score == _questions.length) {
      feedbackText = "Perfect! You're the ultimate Bogor Foodie! 👑";
    } else if (_score >= 15) {
      feedbackText = "Amazing! You really know your stuff! 🌟";
    } else if (_score >= 10) {
      feedbackText = "Good job! But there's more to explore! 🏃‍♂️";
    } else {
      feedbackText = "Time to eat more Bogor food! 🍜";
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_events, size: 100, color: Colors.amber[500]),
            const SizedBox(height: 24),
            Text(
              'Quiz Completed!',
              style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green[800]),
            ),
            const SizedBox(height: 16),
            Text(
              'You scored $_score out of ${_questions.length}',
              style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey[700], fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              feedbackText,
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.orange[700], fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _restartQuiz,
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: Text(
                  'Play Again',
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}