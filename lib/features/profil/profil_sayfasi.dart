import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/veriler.dart';
import '../giris/giris_ekrani.dart';

class ProfilSayfasi extends StatelessWidget {
  const ProfilSayfasi({super.key});

  Widget istatistik(String sayi, String yazi) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(color: kartRengi, borderRadius: BorderRadius.circular(18)),
          child: Column(children: [
            Text(sayi, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kehribar)),
            Text(yazi, style: const TextStyle(color: soluk, fontSize: 12)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final katildiklarim = etkinlikler.where((e) => e.katildim).toList();
    final gonderiSayisi = gonderiler.where((g) => g.yazar == kullaniciAdi).length;
    const ilgiAlanlari = ['💻 Yazılım', '🤖 Yapay Zeka', '🎸 Müzik', '⚽ Futbol', '📷 Fotoğraf', '♟️ Satranç'];

    return ListView(padding: EdgeInsets.zero, children: [
      // kapak resmi ve üstüne taşan profil fotoğrafı
      Stack(clipBehavior: Clip.none, alignment: Alignment.bottomCenter, children: [
        const Resim('$resimler/profil_kapak.jpg', yukseklik: 190),
        Positioned(
          bottom: -50,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(gradient: sicakGecis, shape: BoxShape.circle),
            child: const KisiAvatari(kullaniciAdi, boyut: 100),
          ),
        ),
      ]),
      const SizedBox(height: 60),
      const Text(kullaniciAdi, textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const Text(bolum, textAlign: TextAlign.center, style: TextStyle(color: soluk)),
      const SizedBox(height: 20),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(children: [
          istatistik('$gonderiSayisi', 'Gönderi'),
          istatistik('${katildiklarim.length}', 'Etkinlik'),
          istatistik('${gonderiler.where((g) => g.kaydedildi).length}', 'Kaydedilen'),
        ]),
      ),
      const BolumBasligi('Katıldığım Etkinlikler'),
      if (katildiklarim.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text('Henüz bir etkinliğe katılmadın. Etkinlikler sekmesine göz at! 🎉',
              style: TextStyle(color: soluk)),
        )
      else
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            children: [
              for (final e in katildiklarim)
                Container(
                  width: 176,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: Resim(e.afis, kose: 14, yukseklik: 110),
                ),
            ],
          ),
        ),
      const BolumBasligi('İlgi Alanlarım'),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Wrap(spacing: 8, runSpacing: 8, children: [
          for (final i in ilgiAlanlari)
            Chip(label: Text(i), backgroundColor: kartRengi, side: BorderSide.none, shape: const StadiumBorder()),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.all(20),
        child: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFFF8A80), minimumSize: const Size.fromHeight(50)),
          icon: const Icon(Icons.logout),
          label: const Text('Çıkış Yap'),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const GirisEkrani())),
        ),
      ),
    ]);
  }
}
