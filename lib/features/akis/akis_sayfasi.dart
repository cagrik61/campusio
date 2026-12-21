import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/etkinlik.dart';
import '../../data/models/gonderi.dart';
import '../../data/veriler.dart';
import '../bildirimler/bildirimler_ekrani.dart';
import '../etkinlikler/etkinlik_detay.dart';
import '../hikayeler/hikaye_ekle.dart';
import '../hikayeler/hikaye_ekrani.dart';
import 'yorumlar.dart';

class AkisSayfasi extends StatefulWidget {
  const AkisSayfasi({super.key});

  @override
  State<AkisSayfasi> createState() => _AkisSayfasiState();
}

class _AkisSayfasiState extends State<AkisSayfasi> {
  final afisKontrol = PageController(viewportFraction: 0.88);

  // başka sayfaya gidip dönünce ekranı yenile
  Future<void> git(Widget sayfa) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => sayfa));
    if (mounted) setState(() {});
  }

  void gonderiEkle() {
    final metin = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: kartRengi,
        title: const Text('Yeni Gönderi'),
        content: TextField(
            controller: metin, autofocus: true, maxLines: 3,
            decoration: const InputDecoration(hintText: 'Kampüste neler oluyor?')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              if (metin.text.isNotEmpty) {
                setState(() => gonderiler.insert(0, Gonderi(kullaniciAdi, metin.text, 'şimdi', 0)));
              }
              Navigator.pop(context);
            },
            child: const Text('Paylaş'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final okunmamis = bildirimler.where((b) => !b.okundu).length;
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: gonderiEkle,
        backgroundColor: mercan,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Paylaş'),
      ),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.only(bottom: 90), children: [
          // selamlama ve bildirim zili
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 12, 0),
            child: Row(children: [
              const Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Merhaba, Demo 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  Text('Kampüste bugün neler var?', style: TextStyle(color: soluk)),
                ]),
              ),
              IconButton.filledTonal(
                onPressed: () => git(const BildirimlerEkrani()),
                icon: Badge(
                  isLabelVisible: okunmamis > 0,
                  label: Text('$okunmamis'),
                  backgroundColor: mercan,
                  child: const Icon(Icons.notifications_none),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          // hikayeler
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                hikayeEkleButonu(),
                for (var i = 0; i < hikayeler.length; i++) hikayeHalkasi(i),
              ],
            ),
          ),
          BolumBasligi('Bugünkü Derslerin', sag: bugununAdi()),
          SizedBox(
            height: 92,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [for (var i = 0; i < dersler.length; i++) dersKarti(i)],
            ),
          ),
          const BolumBasligi('Öne Çıkan Etkinlikler', sag: 'Kaydır →'),
          SizedBox(
            height: 196,
            child: PageView(controller: afisKontrol, children: [
              for (final e in etkinlikler) afisKarti(e),
            ]),
          ),
          const BolumBasligi('Kampüs Akışı'),
          for (final g in gonderiler) gonderiKarti(g),
        ]),
      ),
    );
  }

  Widget hikayeEkleButonu() => GestureDetector(
        onTap: () async {
          await hikayeEkle(context);
          if (mounted) setState(() {});
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Column(children: [
            Stack(children: [
              const Padding(padding: EdgeInsets.all(4), child: KisiAvatari(kullaniciAdi, boyut: 60)),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: arkaPlan, shape: BoxShape.circle),
                  child: const CircleAvatar(
                      radius: 11, backgroundColor: mercan, child: Icon(Icons.add, size: 16, color: Colors.white)),
                ),
              ),
            ]),
            const SizedBox(height: 4),
            const Text('Hikaye ekle', style: TextStyle(fontSize: 12)),
          ]),
        ),
      );

  Widget hikayeHalkasi(int i) {
    final h = hikayeler[i];
    return GestureDetector(
      onTap: () => git(HikayeEkrani(baslangic: i)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(children: [
          // görülmemiş hikayenin çevresi renkli, görülmüşün gri
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: h.goruldu ? null : sicakGecis,
              color: h.goruldu ? Colors.white24 : null,
            ),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: arkaPlan, shape: BoxShape.circle),
              child: hikayeAvatari(h, 58),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 72,
            child: Text(
              h.sahip == kullaniciAdi ? 'Sen' : h.sahip.split(' ')[0],
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: h.goruldu ? soluk : Colors.white),
            ),
          ),
        ]),
      ),
    );
  }

  Widget dersKarti(int i) {
    final (saat, ders, sinif) = dersler[i];
    final siradaki = i == 0;
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: siradaki ? sicakGecis : null,
        color: siradaki ? null : kartRengi,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Row(children: [
          const Icon(Icons.schedule, size: 14),
          Text(' $saat', style: kalin),
          const Spacer(),
          if (siradaki) const Text('SIRADAKİ', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 6),
        Text(ders, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(sinif, style: TextStyle(fontSize: 12, color: siradaki ? Colors.white : soluk)),
      ]),
    );
  }

  Widget afisKarti(Etkinlik e) => GestureDetector(
        onTap: () => git(EtkinlikDetay(etkinlik: e)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Hero(tag: e.afis, child: Resim(e.afis, kose: 20, yukseklik: 196)),
        ),
      );

  Widget gonderiKarti(Gonderi g) => Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: kartRengi, borderRadius: BorderRadius.circular(22)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            KisiAvatari(g.yazar, boyut: 42),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(g.yazar, style: kalin),
                Text(g.zaman, style: const TextStyle(color: soluk, fontSize: 12)),
              ]),
            ),
            const Icon(Icons.more_horiz, color: soluk),
          ]),
          const SizedBox(height: 12),
          Text(g.metin, style: const TextStyle(fontSize: 15, height: 1.4)),
          if (g.resim != null) ...[const SizedBox(height: 12), Resim(g.resim!, kose: 16, yukseklik: 200)],
          const SizedBox(height: 4),
          Row(children: [
            IconButton(
              onPressed: () => setState(() => g.begen()),
              icon: Icon(g.begendim ? Icons.favorite : Icons.favorite_border, color: g.begendim ? mercan : soluk),
            ),
            Text('${g.begeni}'),
            const SizedBox(width: 6),
            IconButton(
              onPressed: () async {
                await yorumlariAc(context, g);
                if (mounted) setState(() {});
              },
              icon: const Icon(Icons.chat_bubble_outline, color: soluk, size: 22),
            ),
            Text('${g.yorumlar.length}'),
            const Spacer(),
            IconButton(
              onPressed: () {
                setState(() => g.kaydedildi = !g.kaydedildi);
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(g.kaydedildi ? 'Gönderi kaydedildi 🔖' : 'Kaydedilenlerden çıkarıldı')));
              },
              icon: Icon(g.kaydedildi ? Icons.bookmark : Icons.bookmark_border, color: g.kaydedildi ? kehribar : soluk),
            ),
          ]),
        ]),
      );
}
