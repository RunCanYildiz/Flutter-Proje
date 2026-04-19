import 'package:flutter/material.dart';
import 'planet.dart';
import 'planet_detail_page.dart';
import 'space_widgets.dart';

class PlanetListPage extends StatefulWidget {
  final bool showFactsMode;
  const PlanetListPage({super.key, this.showFactsMode = false});

  @override
  State<PlanetListPage> createState() => _PlanetListPageState();
}

class _PlanetListPageState extends State<PlanetListPage> {
  String searchText = '';

  List<Planet> get filtered => planets
      .where((p) => p.name.toLowerCase().contains(searchText.toLowerCase()))
      .toList();

  @override
  Widget build(BuildContext context) => SpaceScaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(widget.showFactsMode ? 'İlginç Bilgiler' : 'Gezegenler'),
        ),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => searchText = v),
              decoration: InputDecoration(
                hintText: widget.showFactsMode ? 'Bilgisini görmek istediğin cisim' : 'Gezegen ara',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: kCardColor.withValues(alpha: 0.95),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('Sonuç bulunamadı.', style: TextStyle(color: Colors.white70)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final p = filtered[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () async {
                          await Navigator.push(context,
                              MaterialPageRoute(builder: (_) => PlanetDetailPage(planet: p)));
                          setState(() {});
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.all(12),
                          decoration: cardDecor(18),
                          child: Row(children: [
                            Hero(tag: p.name, child: Image.asset(p.image, width: 82, height: 82)),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Row(children: [
                                  Expanded(child: Text(p.name,
                                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                                  if (p.isDwarf)
                                    const Text('Cüce',
                                        style: TextStyle(
                                            color: Colors.orangeAccent,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold)),
                                ]),
                                const SizedBox(height: 6),
                                Text(
                                  widget.showFactsMode ? p.fact : p.subtitle,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: widget.showFactsMode ? Colors.cyanAccent : Colors.white70,
                                      fontSize: 13,
                                      height: 1.4),
                                ),
                              ]),
                            ),
                          ]),
                        ),
                      );
                    },
                  ),
          ),
        ]),
      );
}
