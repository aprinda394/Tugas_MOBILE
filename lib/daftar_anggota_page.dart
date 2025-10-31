import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detail_anggota_page.dart';

class DaftarAnggotaPage extends StatelessWidget {
  const DaftarAnggotaPage({super.key});

  final List<Map<String, String>> anggota = const [
    {
      'nama': 'Helmi Septian',
      'gambar': 'assets/helmi.jpg',
      'npm': '5520123049',
      'kelas': 'IF-B 23',
    },
    {
      'nama': 'Aprinda Dwi Maulana Putra',
      'gambar': 'assets/aprinda.jpg',
      'npm': '5520123043',
      'kelas': 'IF-B 23',
    },
    {
      'nama': 'Muhamad Syahrial Alwi',
      'gambar': 'assets/alwi.jpg',
      'npm': '5520123061',
      'kelas': 'IF-B 23',
    },
    {
      'nama': 'Muhammad Rafiadurunnafis',
      'gambar': 'assets/rafiad.jpg',
      'npm': '5520123059',
      'kelas': 'IF-B 23',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Teman TeknoKu',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF8B5A3C),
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
            final a = anggota[index];
            final gambar = a['gambar'] ?? '';
            final nama = a['nama'] ?? 'Tanpa Nama';
            final npm = a['npm'] ?? 'N/A';
            final kelas = a['kelas'] ?? 'N/A';

            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: Duration(milliseconds: 400 + (index * 100)),
              builder: (context, value, child) => Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, (1 - value) * 15),
                  child: child,
                ),
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD4896C).withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: AssetImage(gambar),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nama,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF8B5A3C),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'NPM $npm',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF6B5B4F),
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            kelas,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF9B7E6B),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailAnggotaPage(
                              nama: nama,
                              npm: npm,
                              kelas: kelas,
                              gambar: gambar,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4896C),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                      ),
                      child: Text(
                        'Lihat',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}