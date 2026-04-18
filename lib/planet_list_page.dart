import 'package:flutter/material.dart';
import 'planet.dart';
import 'planet_detail_page.dart';

class PlanetListPage extends StatefulWidget {
  final bool showFactsMode;

  const PlanetListPage({super.key, this.showFactsMode = false});

  @override
  State<PlanetListPage> createState() => _PlanetListPageState();
}

class _PlanetListPageState extends State<PlanetListPage> {
  final TextEditingController _searchController = TextEditingController();
  String searchText = '';

  List<Planet> get filteredPlanets {
    return planets.where((planet) {
      return planet.name.toLowerCase().contains(searchText.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = filteredPlanets;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.showFactsMode ? 'İlginç Bilgiler' : 'Gezegenler'),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/space_bg.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.42)),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => searchText = value),
                  decoration: InputDecoration(
                    hintText: widget.showFactsMode
                        ? 'Bilgisini görmek istediğin cisim'
                        : 'Gezegen ara',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFF102235).withValues(alpha: 0.95),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: list.isEmpty
                    ? const Center(
                        child: Text(
                          'Sonuç bulunamadı.',
                          style: TextStyle(color: Colors.white70),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final planet = list[index];
                          return InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PlanetDetailPage(planet: planet),
                                ),
                              );
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF102235).withValues(alpha: 0.94),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                children: [
                                  Hero(
                                    tag: planet.name,
                                    child: Image.asset(
                                      planet.image,
                                      width: 82,
                                      height: 82,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                planet.name,
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            if (planet.isDwarf)
                                              const Text(
                                                'Cüce',
                                                style: TextStyle(
                                                  color: Colors.orangeAccent,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          widget.showFactsMode ? planet.fact : planet.subtitle,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: widget.showFactsMode
                                                ? Colors.cyanAccent
                                                : Colors.white70,
                                            fontSize: 13,
                                            height: 1.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}