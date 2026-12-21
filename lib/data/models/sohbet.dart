class Mesaj {
  String yazan, metin, saat;
  Mesaj(this.yazan, this.metin, this.saat);
}

class Sohbet {
  String ad;
  List<Mesaj> mesajlar;
  bool grup, cevrimici;
  int uyeSayisi, okunmamis;

  Sohbet(this.ad, this.mesajlar, {this.grup = false, this.cevrimici = false, this.uyeSayisi = 2, this.okunmamis = 0});
}
