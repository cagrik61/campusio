import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/etkinlik.dart';
import '../../data/veriler.dart';
import 'etkinlik_detay.dart';

class EtkinliklerSayfasi extends StatefulWidget {
  const EtkinliklerSayfasi({super.key});

  @override
  State<EtkinliklerSayfasi> createState() => _EtkinliklerSayfasiState();
}

class _EtkinliklerSayfasiState extends State<EtkinliklerSayfasi> {
  String kategori = 'Tümü';
  final kategoriler = ['Tümü', 'Teknoloji', 'Müzik', 'Spor', 'Kariyer'];

  @override
  Widget build(BuildContext context) {
    final liste = etkinlikler.where((e) => kategori == 'Tümü' || e.kategori == kategori).toList();
    return SafeArea(
      child: ListView(padding: const EdgeInsets.only(bottom: 20), children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 2),
          child: Text('Etkinlikler', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text('Kampüste bu hafta neler var?', style: TextStyle(color: soluk)),
        ),
        // kategori filtresi
        SizedBox(
          height: 64,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              for (final k in kategoriler)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(k),
                    selected: kategori == k,
                    onSelected: (_) => setState(() => kategori = k),
                    selectedColor: mercan,
                    backgroundColor: kartRengi,
                    showCheckmark: false,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                  ),
                ),
            ],
          ),
        ),
        for (final e in liste) etkinlikKarti(e),
      ]),
    );
  }

  Widget etkinlikKarti(Etkinlik e) => GestureDetector(
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => EtkinlikDetay(etkinlik: e)));
          if (mounted) setState(() {});
        },
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: kartRengi, borderRadius: BorderRadius.circular(24)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Hero(tag: e.afis, child: Resim(e.afis, yukseklik: 190)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(e.kulup.toUpperCase(),
                    style: const TextStyle(color: mercan, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                const SizedBox(height: 4),
                Text(e.baslik, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('${e.tarih} · ${e.saat}  •  ${e.yer}', style: const TextStyle(color: soluk)),
                const SizedBox(height: 14),
                Row(children: [
                  const KatilimciAvatarlari(),
                  Text('+${e.katilimci} kişi', style: const TextStyle(color: soluk)),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => setState(() => etkinligeKatil(e)),
                    style: FilledButton.styleFrom(
                      backgroundColor: e.katildim ? turkuaz : mercan,
                      foregroundColor: e.katildim ? arkaPlan : Colors.white,
                    ),
                    child: Text(e.katildim ? 'Katıldın ✓' : 'Katıl'),
                  ),
                ]),
              ]),
            ),
          ]),
        ),
      );
}
