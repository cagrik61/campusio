import 'package:flutter/material.dart';

import '../../data/models/sohbet.dart';
import '../tema.dart';

// her kişinin avatar resmi
const _avatarlar = {
  'Elif Yılmaz': 'elif',
  'Mert Kaya': 'mert',
  'Zeynep Demir': 'zeynep',
  'Can Öztürk': 'can',
  'Ayşe Şahin': 'ayse',
  'Burak Aydın': 'burak',
  kullaniciAdi: 'demo',
};

String avatarYolu(String isim) => 'assets/resimler/avatar_${_avatarlar[isim] ?? 'demo'}.png';

class Resim extends StatelessWidget {
  final String yol;
  final double? yukseklik;
  final double kose;
  const Resim(this.yol, {super.key, this.yukseklik, this.kose = 0});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(kose),
        child: Image.asset(yol,
            height: yukseklik,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) => Container(
                height: yukseklik ?? 180, color: kartRengi, child: const Icon(Icons.image, color: soluk))),
      );
}

class KisiAvatari extends StatelessWidget {
  final String isim;
  final double boyut;
  const KisiAvatari(this.isim, {super.key, this.boyut = 40});

  @override
  Widget build(BuildContext context) => ClipOval(
        child: Image.asset(avatarYolu(isim),
            width: boyut,
            height: boyut,
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) => Container(
                width: boyut,
                height: boyut,
                color: lila,
                alignment: Alignment.center,
                child: Text(isim[0], style: TextStyle(fontWeight: FontWeight.bold, fontSize: boyut * 0.4)))),
      );
}

// grup sohbetlerinde resim yerine simge
Widget sohbetAvatari(Sohbet s, double boyut) => s.grup
    ? Container(
        width: boyut,
        height: boyut,
        decoration: const BoxDecoration(shape: BoxShape.circle, gradient: sicakGecis),
        child: Icon(Icons.groups, color: Colors.white, size: boyut * 0.5))
    : KisiAvatari(s.ad, boyut: boyut);

// üst üste binen küçük katılımcı resimleri
class KatilimciAvatarlari extends StatelessWidget {
  const KatilimciAvatarlari({super.key});

  @override
  Widget build(BuildContext context) {
    const kisiler = ['Elif Yılmaz', 'Can Öztürk', 'Zeynep Demir'];
    return SizedBox(
      width: 76,
      height: 32,
      child: Stack(children: [
        for (var i = 0; i < kisiler.length; i++)
          Positioned(
            left: i * 22.0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: kartRengi, shape: BoxShape.circle),
              child: KisiAvatari(kisiler[i], boyut: 28),
            ),
          ),
      ]),
    );
  }
}

class BolumBasligi extends StatelessWidget {
  final String baslik;
  final String? sag;
  const BolumBasligi(this.baslik, {super.key, this.sag});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        child: Row(children: [
          Text(baslik, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Spacer(),
          if (sag != null) Text(sag!, style: const TextStyle(color: mercan, fontWeight: FontWeight.w600)),
        ]),
      );
}
