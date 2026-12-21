import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../data/models/hikaye.dart';
import '../../data/veriler.dart';

Future<void> hikayeEkle(BuildContext context) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: kartRengi,
      builder: (_) => const HikayeEkle(),
    );

class HikayeEkle extends StatefulWidget {
  const HikayeEkle({super.key});

  @override
  State<HikayeEkle> createState() => _HikayeEkleState();
}

class _HikayeEkleState extends State<HikayeEkle> {
  final yazi = TextEditingController();
  String? secilen; // null ise sadece yazılı hikaye
  final arkaPlanlar = [
    '$resimler/gonderi_kampus.jpg',
    '$resimler/gonderi_kutuphane.jpg',
    '$resimler/gonderi_kafeterya.jpg',
    '$resimler/afis_konser.jpg',
    '$resimler/afis_hackathon.jpg',
  ];

  void paylas() {
    if (yazi.text.trim().isEmpty) return;
    final kart = HikayeKarti(yazi.text.trim(), resim: secilen);
    final benim = hikayeler.where((h) => h.sahip == kullaniciAdi);
    if (benim.isNotEmpty) {
      benim.first.kartlar.add(kart);
      benim.first.goruldu = false;
    } else {
      hikayeler.insert(0, Hikaye(kullaniciAdi, 'şimdi', [kart]));
    }
    Navigator.pop(context);
  }

  Widget secenek(String? resim) => GestureDetector(
        onTap: () => setState(() => secilen = resim),
        child: Container(
          width: 56,
          margin: const EdgeInsets.only(right: 8),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: resim == null ? sicakGecis : null,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: secilen == resim ? Colors.white : Colors.transparent, width: 2),
          ),
          child: resim == null
              ? const Icon(Icons.text_fields)
              : Image.asset(resim, fit: BoxFit.cover, errorBuilder: (c, e, s) => const SizedBox()),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Yeni Hikaye', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        // önizleme
        Container(
          height: 160,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(gradient: sicakGecis, borderRadius: BorderRadius.circular(20)),
          child: Stack(fit: StackFit.expand, children: [
            if (secilen != null) Image.asset(secilen!, fit: BoxFit.cover, errorBuilder: (c, e, s) => const SizedBox()),
            Container(color: Colors.black26),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(yazi.text.isEmpty ? 'Hikayene bir şey yaz ✍️' : yazi.text,
                    textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 56,
          child: ListView(scrollDirection: Axis.horizontal, children: [
            secenek(null),
            for (final r in arkaPlanlar) secenek(r),
          ]),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: yazi,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: 'Ne paylaşmak istersin?'),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: paylas,
            icon: const Icon(Icons.send),
            label: const Text('Hikayende paylaş', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ]),
    );
  }
}
