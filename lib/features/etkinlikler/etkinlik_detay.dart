import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/etkinlik.dart';
import '../../data/veriler.dart';

class EtkinlikDetay extends StatefulWidget {
  final Etkinlik etkinlik;
  const EtkinlikDetay({super.key, required this.etkinlik});

  @override
  State<EtkinlikDetay> createState() => _EtkinlikDetayState();
}

class _EtkinlikDetayState extends State<EtkinlikDetay> {
  Widget bilgiSatiri(IconData ikon, String baslik, String deger) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: mercan.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(14)),
            child: Icon(ikon, color: mercan),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(baslik, style: const TextStyle(color: soluk, fontSize: 12)),
            Text(deger, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ]),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final e = widget.etkinlik;
    return Scaffold(
      body: ListView(padding: EdgeInsets.zero, children: [
        Stack(children: [
          Hero(tag: e.afis, child: Resim(e.afis, yukseklik: 260)),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 8,
            left: 12,
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: Colors.black45),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(e.kulup.toUpperCase(),
                style: const TextStyle(color: mercan, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            const SizedBox(height: 6),
            Text(e.baslik, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            // geri sayım
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: turkuaz.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
              child: Text(e.kalanGun <= 0 ? 'Bugün! 🎉' : '${e.kalanGun} gün kaldı ⏳',
                  style: const TextStyle(color: turkuaz, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
            bilgiSatiri(Icons.calendar_month, 'Tarih', e.tarih),
            bilgiSatiri(Icons.schedule, 'Saat', e.saat),
            bilgiSatiri(Icons.place_outlined, 'Yer', e.yer),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    bildirimEkle('${e.baslik} takvimine eklendi 📅', Icons.calendar_month, kehribar);
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Takvimine eklendi 📅')));
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Takvime ekle'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Etkinlik bağlantısı kopyalandı 🔗'))),
                  icon: const Icon(Icons.share),
                  label: const Text('Paylaş'),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            const Text('Hakkında', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(e.aciklama, style: const TextStyle(color: soluk, height: 1.5, fontSize: 15)),
            const SizedBox(height: 20),
            Row(children: [
              const KatilimciAvatarlari(),
              Text('${e.katilimci} kişi katılıyor', style: const TextStyle(color: soluk)),
            ]),
          ]),
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            height: 56,
            child: FilledButton.icon(
              onPressed: () => setState(() => etkinligeKatil(e)),
              style: FilledButton.styleFrom(
                backgroundColor: e.katildim ? turkuaz : mercan,
                foregroundColor: e.katildim ? arkaPlan : Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              ),
              icon: Icon(e.katildim ? Icons.check_circle : Icons.add_circle_outline),
              label: Text(e.katildim ? 'Katılıyorsun' : 'Etkinliğe Katıl',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }
}
