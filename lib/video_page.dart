import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  final List<Map<String, String>> videos = const [
    {
      'judul': 'Lando Norris pool Laps Mexican GP 2025',
      'url': 'https://youtu.be/1ML-7FvHcYk?si=ki2UfSYzW6EToSEe',
      'thumbnail': 'https://img.youtube.com/vi/1ML-7FvHcYk/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 United States Grand Prix',
      'url': 'https://youtu.be/lqDFtwA7EKQ?si=28qqvoQnabvy3z80',
      'thumbnail': 'https://img.youtube.com/vi/lqDFtwA7EKQ/0.jpg',
    },
    {
      'judul': 'George Russells Pole Lap 2025 Singapore Grand Prix',
      'url': 'https://youtu.be/UsYE6ctkLEg?si=fgFxK2eVJAA_aJMp',
      'thumbnail': 'https://img.youtube.com/vi/UsYE6ctkLEg/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 Azerbaijan Grand Prix',
      'url': 'https://youtu.be/eRWzYPUJsvc?si=HqGzETdcy544p1dw',
      'thumbnail': 'https://img.youtube.com/vi/eRWzYPUJsvc/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 Italian GP',
      'url': 'https://youtu.be/wgZdpFRpZCs?si=t7Anz8N8wJqvUGx7',
      'thumbnail': 'https://img.youtube.com/vi/wgZdpFRpZCs/0.jpg',
    },
    {
      'judul':
          'Oscar Piastri Sets Track Record With Pole Lap 2025 Dutch Grand Prix',
      'url': 'https://youtu.be/QGIEhlHEUKI?si=BUZQ4ys3-4Jfpm9M',
      'thumbnail': 'https://img.youtube.com/vi/QGIEhlHEUKI/0.jpg',
    },
    {
      'judul': 'Charles Leclercs Pole Lap 2025 Hungarian Grand Prix',
      'url': 'https://youtu.be/t0STbmZj1pM?si=OBOv5hdQ-P2kjhqo',
      'thumbnail': 'https://img.youtube.com/vi/t0STbmZj1pM/0.jpg',
    },
    {
      'judul': 'Lando Norris Pole Lap 2025 Belgian Grand Prix',
      'url': 'https://youtu.be/dO7UdNWjtsw?si=nltxVlJMfDT2SJYc',
      'thumbnail': 'https://img.youtube.com/vi/dO7UdNWjtsw/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 British Grand Prix',
      'url': 'https://youtu.be/ooeujTa2-k8?si=i6MAKd_7P1uvEa4h',
      'thumbnail': 'https://img.youtube.com/vi/ooeujTa2-k8/0.jpg',
    },
    {
      'judul': 'Lando Norris Pole Lap 2025 Austrian Grand Prix',
      'url': 'https://youtu.be/nEWdQ4QeF5w?si=mipQLzKQn0dj93Vp',
      'thumbnail': 'https://img.youtube.com/vi/nEWdQ4QeF5w/0.jpg',
    },
  ];

  // Fungsi buka link di YouTube / browser
  Future<void> _launchVideo(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak bisa membuka URL: $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Video seputar Formula 1',
          style: GoogleFonts.poppins(
            fontSize: 24,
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
        child: GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.5,
          ),
          itemCount: videos.length,
          itemBuilder: (context, index) {
            final video = videos[index];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _launchVideo(video['url']!),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFD4896C),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        video['thumbnail']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            color: const Color(0xFFFFE8CC),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFD4896C),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black26,
                    ),
                  ),
                  const Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Video ${index + 1}',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: const Color(0xFF8B5A3C),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}