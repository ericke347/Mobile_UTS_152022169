import 'package:flutter/material.dart';

class BeritaPage extends StatelessWidget {
  final List<Map<String, String>> beritaList = [
    {
      "judul": "Teknologi AI Terbaru",
      "isi": "OpenAI meluncurkan ChatGPT-4 yang lebih cerdas dan cepat.",
      "image": "https://images.unsplash.com/photo-1519125323398-675f0ddb6308"
    },
    {
      "judul": "Hujan Deras Bandung",
      "isi": "BMKG: Hujan deras diperkirakan mengguyur Bandung pekan ini.",
      "image": "https://images.unsplash.com/photo-1506744038136-46273834b3fb"
    },
    {
      "judul": "Tips Sehat",
      "isi": "Perbanyak makan buah dan olahraga minimal 3x seminggu.",
      "image": "https://images.unsplash.com/photo-1465101046530-73398c7f28ca"
    },
    {
      "judul": "Lalu Lintas Lancar",
      "isi": "Setelah hujan besar, lalu lintas kota Bandung tetap kondusif.",
      "image": "https://images.unsplash.com/photo-1517649763962-0c623066013b"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: beritaList.length,
      itemBuilder: (context, index) {
        final berita = beritaList[index];
        return Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          margin: const EdgeInsets.only(bottom: 18),
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                berita['image']!,
                width: 66,
                height: 66,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(berita['judul']!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 17)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 3.0),
              child: Text(berita['isi']!,
                  style: const TextStyle(fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
            ),
          ),
        );
      },
    );
  }
}
