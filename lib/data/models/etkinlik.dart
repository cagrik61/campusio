class Etkinlik {
  String baslik, kulup, kategori, tarih, saat, yer, afis, aciklama;
  DateTime gunu;
  int katilimci;
  bool katildim = false;

  Etkinlik({
    required this.baslik,
    required this.kulup,
    required this.kategori,
    required this.gunu,
    required this.tarih,
    required this.saat,
    required this.yer,
    required this.afis,
    required this.aciklama,
    required this.katilimci,
  });

  // etkinliğe kaç gün kaldı
  int get kalanGun {
    final bugun = DateTime.now();
    return gunu.difference(DateTime(bugun.year, bugun.month, bugun.day)).inDays;
  }

  void katilDegistir() {
    katildim = !katildim;
    katilimci += katildim ? 1 : -1;
  }
}
