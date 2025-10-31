import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AkunPage extends StatelessWidget {
  const AkunPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Profil Akun",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 22,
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
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.scale(scale: value, child: child),
            ),
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              elevation: 8,
              shadowColor: const Color(0xFFD4896C).withOpacity(0.3),
              margin: const EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('assets/aprinda.jpg'),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aprinda Dwi Maulana Putra',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF8B5A3C),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mahasiswa Informatika - UNSUR',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: const Color(0xFF6B5B4F),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Pemrograman Piranti Bergerak',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF9B7E6B),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Divider(
                      indent: 40,
                      endIndent: 40,
                      color: const Color(0xFFD4896C).withOpacity(0.3),
                    ),
                    Text(
                      '""',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF9B7E6B),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}