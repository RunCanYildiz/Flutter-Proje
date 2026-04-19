import 'package:flutter/material.dart';
import 'planet.dart';
import 'planet_list_page.dart';
import 'planet_detail_page.dart';
import 'space_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final highlighted = planets[2];
    final topPlanets = planets.take(5).toList();

    return SpaceScaffold(
      extendBehindAppBar: true,
      overlayOpacity: 0.35,
      appBar: AppBar(title: const Text('Gezegen Keşifcim')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F2134).withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.25)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.rocket_launch, color: Colors.cyanAccent, size: 28),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Uzayın Derinliklerine Yolculuk',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        SizedBox(height: 12),
                        Text(
                          '8 gezegen ve 2 cüce gezegeni keşfet, ilginç bilgileri oku ve istediğin cisimlerin detay sayfasına geç.',
                          style: TextStyle(color: Colors.white70, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _HomeButton('Gezegenleri Keşfet', Icons.public,
                      () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanetListPage()))),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _HomeButton('İlginç Bilgiler', Icons.auto_awesome,
                      () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanetListPage(showFactsMode: true)))),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Öne Çıkanlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 168,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: topPlanets.length,
                itemBuilder: (context, i) {
                  final p = topPlanets[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PlanetDetailPage(planet: p))),
                    child: Container(
                      width: 138,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: cardDecor(),
                      child: Column(children: [
                        const SizedBox(height: 12),
                        Hero(tag: p.name, child: Image.asset(p.image, width: 82, height: 82)),
                        const SizedBox(height: 10),
                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(p.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white70, fontSize: 11)),
                        ),
                      ]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            const Text('Bugünün Seçimi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PlanetDetailPage(planet: highlighted))),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: cardDecor(22),
                child: Row(children: [
                  Hero(tag: highlighted.name, child: Image.asset(highlighted.image, width: 88, height: 88)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(highlighted.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(highlighted.subtitle, style: const TextStyle(color: Colors.cyanAccent, fontSize: 13)),
                      const SizedBox(height: 8),
                      Text(highlighted.fact, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white70, height: 1.4)),
                    ]),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _HomeButton(this.title, this.icon, this.onTap);

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          height: 110,
          padding: const EdgeInsets.all(16),
          decoration: cardDecor(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: Colors.cyanAccent, size: 28),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          ]),
        ),
      );
}
