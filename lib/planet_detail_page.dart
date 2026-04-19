import 'package:flutter/material.dart';
import 'planet.dart';
import 'space_widgets.dart';

class PlanetDetailPage extends StatefulWidget {
  final Planet planet;
  const PlanetDetailPage({super.key, required this.planet});

  @override
  State<PlanetDetailPage> createState() => _PlanetDetailPageState();
}

class _PlanetDetailPageState extends State<PlanetDetailPage> {
  @override
  Widget build(BuildContext context) {
    final p = widget.planet;
    return SpaceScaffold(
      overlayOpacity: 0.45,
      appBar: AppBar(
      leading: IconButton(
       icon: const Icon(Icons.arrow_back),
       onPressed: () => Navigator.pop(context),
       ),
  title: Text(p.name),
),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: cardDecor(24),
            child: Column(children: [
              Hero(tag: p.name, child: Image.asset(p.image, height: 180)),
              const SizedBox(height: 12),
              Text(p.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(p.subtitle, textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.cyanAccent, fontSize: 15)),
            ]),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: cardDecor(),
            child: Text(p.description,
                style: const TextStyle(color: Colors.white70, height: 1.6, fontSize: 15)),
          ),
          const SizedBox(height: 18),
          const Text('Temel Bilgiler', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _InfoBox('Uzaklık', p.distance),
              _InfoBox('Çap', p.diameter),
              _InfoBox('Sıcaklık', p.temperature),
              _InfoBox('Gün', p.dayLength),
              _InfoBox('Uydu', '${p.moons}'),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A2340), Color(0xFF2D1B6E)]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.auto_awesome, color: Colors.orangeAccent),
                SizedBox(width: 8),
                Text('İlginç Bilgi',
                    style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold, fontSize: 16)),
              ]),
              const SizedBox(height: 10),
              Text(p.fact, style: const TextStyle(color: Colors.white, height: 1.5, fontSize: 14)),
            ]),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
  setState(() => p.isFavorite = !p.isFavorite);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(p.isFavorite
          ? '${p.name} favorilere eklendi'
          : '${p.name} favorilerden çıkarıldı'),
    ),
  );
},
            icon: Icon(p.isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(p.isFavorite ? 'Favorilerden Çıkar' : 'Favorilere Ekle'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A3A56),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String title, value;
  const _InfoBox(this.title, this.value);

  @override
  Widget build(BuildContext context) => Container(
        width: 150,
        padding: const EdgeInsets.all(14),
        decoration: cardDecor(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        ]),
      );
}
