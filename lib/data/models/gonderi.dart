class Yorum {
  final String yazar, metin;
  Yorum(this.yazar, this.metin);
}

class Gonderi {
  String yazar, metin, zaman;
  String? resim;
  int begeni;
  List<Yorum> yorumlar;
  bool begendim = false, kaydedildi = false;

  Gonderi(this.yazar, this.metin, this.zaman, this.begeni, {this.resim, List<Yorum>? yorumlar})
      : yorumlar = yorumlar ?? [];

  void begen() {
    begendim = !begendim;
    begeni += begendim ? 1 : -1;
  }
}
