import 'package:flutter/material.dart';

class CuacaPage extends StatelessWidget {
  const CuacaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF5AC8FA), Color(0xFF007AFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wb_sunny, size: 64, color: Colors.amberAccent),
              const SizedBox(width: 16),
              const Text(
                '30°C',
                style: TextStyle(
                  fontSize: 60,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 2),
                      blurRadius: 10,
                      color: Colors.black26,
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Bandung, Minggu Cerah',
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 18),
          Card(
            color: Colors.white.withOpacity(0.22),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  WeatherInfo(icon: Icons.water_drop, label: "Kelembapan", value: "70%"),
                  WeatherInfo(icon: Icons.air, label: "Angin", value: "12 km/h"),
                  WeatherInfo(icon: Icons.thermostat, label: "Feels Like", value: "32°C"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 38),
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(7, (i) {
                const days = ['SEN', 'SEL', 'RAB', 'KAM', 'JUM', 'SAB', 'MIN'];
                final temps = ['30°', '27°', '28°', '29°', '31°', '30°', '28°'];
                final icons = [Icons.wb_sunny, Icons.wb_cloudy, Icons.grain, Icons.thunderstorm, Icons.cloud, Icons.wb_sunny, Icons.cloud];
                return Container(
                  width: 74,
                  margin: EdgeInsets.only(right: 14),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.17),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white30)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icons[i], color: Colors.amberAccent, size: 32),
                      Text(days[i], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(temps[i], style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                );
              }),
            ),
          )
        ],
      ),
    );
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const WeatherInfo({required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.amberAccent, size: 28),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}
