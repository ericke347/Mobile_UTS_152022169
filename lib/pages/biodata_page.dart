import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // untuk format tanggal

class BiodataPage extends StatefulWidget {
  const BiodataPage({super.key});

  @override
  State<BiodataPage> createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController(text: '152022169');
  final _hobiController = TextEditingController();
  String? _selectedProdi = 'Informatika';
  String? _selectedGender = 'Laki-laki';
  DateTime? _selectedDate;

  final List<String> _prodiList = [
    'Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Manajemen',
    'Akuntansi'
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _hobiController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(2000),
      firstDate: DateTime(1980),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // BIRU TUA untuk background
      body: Container(
        color: const Color(0xFF15336C), // biru tua gelap
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: const [
                  Icon(Icons.person_pin, color: Colors.amber, size: 28),
                  SizedBox(width: 10),
                  Text(
                    "Biodata",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                "Isi data diri.",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage('assets/test.jpg'),
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.upload, color: Colors.amber),
                      label: const Text(
                        "Profile",
                        style: TextStyle(color: Colors.amberAccent),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _buildInputField("Nama Lengkap", _namaController),
              const SizedBox(height: 12),
              _buildInputField("NIM", _nimController),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF101010), // HITAM untuk dropdown
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedProdi,
                    dropdownColor: const Color(0xFF22232A),
                    isExpanded: true,
                    items: _prodiList.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: const TextStyle(color: Colors.white)),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedProdi = newValue!;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Jenis Kelamin",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      activeColor: Colors.grey,
                      title: const Text("Laki-laki", style: TextStyle(color: Colors.white)),
                      value: "Laki-laki",
                      groupValue: _selectedGender,
                      onChanged: (value) {
                        setState(() {
                          _selectedGender = value;
                        });
                      },
                      tileColor: const Color(0xFF101010),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      activeColor: Colors.blue,
                      title: const Text("Perempuan", style: TextStyle(color: Colors.white)),
                      value: "Perempuan",
                      groupValue: _selectedGender,
                      onChanged: (value) {
                        setState(() {
                          _selectedGender = value;
                        });
                      },
                      tileColor: const Color(0xFF101010),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildInputField("Hobi / Minat", _hobiController),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  side: const BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _selectDate(context),
                icon: const Icon(Icons.calendar_today, color: Colors.blue),
                label: Text(
                  _selectedDate == null
                      ? "Pilih Tanggal Lahir"
                      : DateFormat('dd MMMM yyyy').format(_selectedDate!),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data biodata disimpan (statis)')),
                    );
                  },
                  child: const Text(
                    "Simpan (Statis)",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF101010), // hitam
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
       child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
