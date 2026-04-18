import 'package:flutter/material.dart';
import 'planet.dart';

class PlanetDetailPage extends StatefulWidget {
  final Planet planet;

  const PlanetDetailPage({super.key, required this.planet});

  @override
  State<PlanetDetailPage> createState() => _PlanetDetailPageState();
}

class _PlanetDetailPageState extends State<PlanetDetailPage> {
  @override
  Widget build(BuildContext context) {
    final planet = widget.planet;

    return Scaffold(
      appBar: AppBar(title: Text(planet.name)),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/space_bg.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.45)),
          ),
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF102235).withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Hero(
                      tag: planet.name,
                      child: Image.asset(planet.image, height: 180),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      planet.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      planet.subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF102235).withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  planet.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    height: 1.6,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Temel Bilgiler',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _InfoBox(title: 'Uzaklık', value: planet.distance),
                  _InfoBox(title: 'Çap', value: planet.diameter),
                  _InfoBox(title: 'Sıcaklık', value: planet.temperature),
                  _InfoBox(title: 'Gün', value: planet.dayLength),
                  _InfoBox(title: 'Uydu', value: '${planet.moons}'),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1A2340), Color(0xFF2D1B6E)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.orangeAccent),
                        SizedBox(width: 8),
                        Text(
                          'İlginç Bilgi',
                          style: TextStyle(
                            color: Colors.orangeAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      planet.fact,
                      style: const TextStyle(
                        color: Colors.white,
                        height: 1.5,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    planet.isFavorite = !planet.isFavorite;
                  });
                },
                icon: Icon(
                  planet.isFavorite ? Icons.favorite : Icons.favorite_border,
                ),
                label: Text(
                  planet.isFavorite ? 'Favorilerden Çıkar' : 'Favorilere Ekle',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A3A56),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String title;
  final String value;

  const _InfoBox({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF102235).withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }
}