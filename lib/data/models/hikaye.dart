import 'kulup.dart';

// hikayedeki tek bir sayfa
class HikayeKarti {
  final String yazi;
  final String? resim; // resim yoksa sadece yazı gösterilir
  const HikayeKarti(this.yazi, {this.resim});
}

class Hikaye {
  final String sahip;
  final String zaman;
  final Kulup? kulup; // kulüp hikayesiyse dolu
  final List<HikayeKarti> kartlar;
  bool goruldu = false;

  Hikaye(this.sahip, this.zaman, this.kartlar, {this.kulup});
}
