import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  final List<Map<String, String>> anggota = const [
    {
      'nama': 'Aprinda Dwi Maulana Putra',
      'gambar': 'assets/aprinda.jpg',
      'Hobi':
          'Perkenalkan, saya Aprinda Dwi Maulana Putra, seorang mahasiswa Program Studi Informatika yang memiliki minat besar terhadap dunia teknologi serta pengembangan sistem informasi. Sejak awal menempuh pendidikan di bidang ini, saya bertekad untuk mendalami dan menguasai berbagai konsep penting dalam pemrograman, analisis sistem, serta penerapan teknologi informasi dalam kehidupan sehari-hari. Dalam proses perkuliahan, saya berupaya untuk tidak hanya memahami teori secara mendalam, tetapi juga menerapkannya melalui berbagai proyek, penelitian kecil, dan eksplorasi mandiri. Selain fokus pada pengembangan akademik, saya juga memiliki hobi yang membantu menjaga keseimbangan antara kreativitas dan produktivitas, yaitu memasak dan membaca buku. Dengan semangat belajar yang tinggi dan keinginan kuat untuk terus berkembang, saya berkomitmen untuk menjadi individu yang mampu berkontribusi dalam kemajuan dunia teknologi informasi.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFD4896C),
        elevation: 0,
        title: Text(
          ' Kelompok 6 ',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF5E9), Color(0xFFFFE8CC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 20),
          itemCount: anggota.length,
          itemBuilder: (context, index) {
            final item = anggota[index];
            return TweenAnimationBuilder<double>(
              duration: Duration(milliseconds: 600 + (index * 100)),
              tween: Tween(begin: 0, end: 1),
              builder: (context, value, child) => Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, (1 - value) * 20),
                  child: child,
                ),
              ),
              child: Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 10),
                elevation: 6,
                shadowColor: const Color(0xFFD4896C).withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundImage: AssetImage(item['gambar']!),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        ' ${item['nama']}',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF8B5A3C),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['Hobi']!,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          color: const Color(0xFF6B5B4F),
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Divider(
                        color: const Color(0xFFD4896C).withOpacity(0.3),
                        thickness: 0.4,
                        indent: 40,
                        endIndent: 40,
                      ),
                      Text(
                        '',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: const Color(0xFF9B7E6B),
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}