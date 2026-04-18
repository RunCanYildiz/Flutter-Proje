class Planet {
  final String name;
  final String subtitle;
  final String description;
  final String image;
  final String distance;
  final String diameter;
  final String temperature;
  final String dayLength;
  final int moons;
  final String fact;
  final bool isDwarf;
  bool isFavorite;

  Planet({
    required this.name,
    required this.subtitle,
    required this.description,
    required this.image,
    required this.distance,
    required this.diameter,
    required this.temperature,
    required this.dayLength,
    required this.moons,
    required this.fact,
    this.isDwarf = false,
    this.isFavorite = false,
  });
}

final List<Planet> planets = [
  Planet(
    name: 'Merkür',
    subtitle: 'Güneş’e en yakın gezegen',
    description: 'Merkür küçük, kayalık ve kraterli bir gezegendir. Atmosferi çok ince olduğu için gece ve gündüz sıcaklık farkı çok yüksektir.',
    image: 'assets/images/mercury.png',
    distance: '57,9 milyon km',
    diameter: '4.879 km',
    temperature: '167°C',
    dayLength: '58,6 Dünya günü',
    moons: 0,
    fact: 'Merkür’de bir gün, bir yıldan daha uzun sürebilir.',
  ),
  Planet(
    name: 'Venüs',
    subtitle: 'En sıcak gezegen',
    description: 'Venüs yoğun karbondioksit atmosferi nedeniyle çok sıcak bir gezegendir. Boyut olarak Dünya’ya benzer ama yüzeyi yaşam için uygun değildir.',
    image: 'assets/images/venus.png',
    distance: '108,2 milyon km',
    diameter: '12.104 km',
    temperature: '464°C',
    dayLength: '243 Dünya günü',
    moons: 0,
    fact: 'Venüs kendi ekseni etrafında ters yönde döner.',
  ),
  Planet(
    name: 'Dünya',
    subtitle: 'Yaşamın olduğu tek bilinen gezegen',
    description: 'Dünya, sıvı suya ve yaşamı destekleyen atmosfere sahip tek bilinen gezegendir. Yüzeyinin büyük kısmı sularla kaplıdır.',
    image: 'assets/images/earth.png',
    distance: '149,6 milyon km',
    diameter: '12.742 km',
    temperature: '15°C',
    dayLength: '24 saat',
    moons: 1,
    fact: 'Dünya yüzeyinin yaklaşık %71’i sudur.',
  ),
  Planet(
    name: 'Mars',
    subtitle: 'Kızıl gezegen',
    description: 'Mars kırmızımsı görünümüyle tanınır. İnce atmosferlidir ve geçmişte yüzeyinde su bulunmuş olabileceğine dair kanıtlar vardır.',
    image: 'assets/images/mars.png',
    distance: '227,9 milyon km',
    diameter: '6.779 km',
    temperature: '-63°C',
    dayLength: '24,6 saat',
    moons: 2,
    fact: 'Mars’ta Olympus Mons adlı dev bir yanardağ vardır.',
  ),
  Planet(
    name: 'Jüpiter',
    subtitle: 'En büyük gezegen',
    description: 'Jüpiter Güneş Sistemi’nin en büyük gezegenidir. Büyük kısmı gazdan oluşur ve çok güçlü bir manyetik alana sahiptir.',
    image: 'assets/images/jupiter.png',
    distance: '778,5 milyon km',
    diameter: '139.820 km',
    temperature: '-110°C',
    dayLength: '9,9 saat',
    moons: 95,
    fact: 'Jüpiter’de Büyük Kırmızı Leke adlı dev bir fırtına vardır.',
  ),
  Planet(
    name: 'Satürn',
    subtitle: 'Halkalarıyla ünlü gezegen',
    description: 'Satürn büyük bir gaz devidir. Onu en ünlü yapan özellik çevresindeki geniş halka sistemidir.',
    image: 'assets/images/saturn.png',
    distance: '1,43 milyar km',
    diameter: '116.460 km',
    temperature: '-140°C',
    dayLength: '10,7 saat',
    moons: 146,
    fact: 'Satürn’ün yoğunluğu sudan daha düşüktür.',
  ),
  Planet(
    name: 'Uranüs',
    subtitle: 'Yan yatmış gibi dönen gezegen',
    description: 'Uranüs mavi-yeşil renkte görünen bir buz devidir. Eksen eğikliği çok fazladır ve bu yüzden farklı görünür.',
    image: 'assets/images/uranus.png',
    distance: '2,87 milyar km',
    diameter: '50.724 km',
    temperature: '-195°C',
    dayLength: '17,2 saat',
    moons: 28,
    fact: 'Uranüs neredeyse yana yatmış halde döner.',
  ),
  Planet(
    name: 'Neptün',
    subtitle: 'Şiddetli rüzgârların gezegeni',
    description: 'Neptün Güneş’e en uzak gezegendir. Çok hızlı rüzgârları ve fırtınalarıyla dikkat çeker.',
    image: 'assets/images/neptune.png',
    distance: '4,5 milyar km',
    diameter: '49.244 km',
    temperature: '-200°C',
    dayLength: '16,1 saat',
    moons: 16,
    fact: 'Neptün’de Güneş Sistemi’nin en hızlı rüzgârları görülür.',
  ),
  Planet(
    name: 'Plüton',
    subtitle: 'Cüce gezegen',
    description: 'Plüton uzun yıllar gezegen olarak bilinse de günümüzde cüce gezegen sınıfındadır. Kuiper Kuşağı’nda yer alır.',
    image: 'assets/images/pluto.png',
    distance: '5,9 milyar km',
    diameter: '2.377 km',
    temperature: '-225°C',
    dayLength: '6,4 Dünya günü',
    moons: 5,
    fact: 'Plüton’un en büyük uydusu Charon ile neredeyse çift sistem gibidir.',
    isDwarf: true,
  ),
  Planet(
    name: 'Eris',
    subtitle: 'Cüce gezegen',
    description: 'Eris, Güneş Sistemi’nin dış bölgelerinde bulunan büyük bir cüce gezegendir. Keşfi, gezegen tanımının yeniden tartışılmasına yol açmıştır.',
    image: 'assets/images/eris.png',
    distance: '10,1 milyar km',
    diameter: '2.326 km',
    temperature: '-231°C',
    dayLength: '25,9 saat',
    moons: 1,
    fact: 'Eris’in keşfi, Plüton’un gezegen sınıfından çıkarılmasında etkili oldu.',
    isDwarf: true,
  ),
];