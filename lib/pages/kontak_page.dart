import 'package:flutter/material.dart';

class KontakPage extends StatelessWidget {
  final List<Map<String, String>> kontakList = [
    {"nama": "Andi Saputra", "telepon": "0812-2233-4455"},
    {"nama": "Dwi Amanda", "telepon": "0813-2211-9988"},
    {"nama": "Nia Rahmawati", "telepon": "0856-3344-7788"},
    {"nama": "Rizky Putra", "telepon": "0878-1122-7755"},
    {"nama": "Linda Handayani", "telepon": "0812-6622-1133"},
    {"nama": "Fajar Hidayat", "telepon": "0852-1234-9001"},
    {"nama": "Yuni Fairuz", "telepon": "0822-6655-7733"},
    {"nama": "Bagas Kurniawan", "telepon": "0877-9090-1234"},
    {"nama": "Tiara Lestari", "telepon": "0838-1023-9090"},
    {"nama": "Erwin Santoso", "telepon": "0896-3301-2211"},
    {"nama": "charmy", "telepon": "0896-3555-6666"},
    {"nama": "edayy", "telepon": "0845-6464-2666"},
    {"nama": "stejing Santoso", "telepon": "0855-6601-2211"},
    {"nama": "edvin", "telepon": "0845-5501-2211"},
    {"nama": "wanz", "telepon": "0823-3301-2211"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: kontakList.length,
      itemBuilder: (context, index) {
        final c = kontakList[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent.shade100,
              child: Text(
                c["nama"]![0],
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            title: Text(c["nama"]!,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(c["telepon"]!),
            trailing: Icon(Icons.phone, color: Colors.blue[700]),
            onTap: () {},
          ),
        );
      },
    );
  }
}
