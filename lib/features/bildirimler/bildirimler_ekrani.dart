import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/bildirim.dart';
import '../../data/veriler.dart';

class BildirimlerEkrani extends StatefulWidget {
  const BildirimlerEkrani({super.key});

  @override
  State<BildirimlerEkrani> createState() => _BildirimlerEkraniState();
}

class _BildirimlerEkraniState extends State<BildirimlerEkrani> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: arkaPlan,
        title: const Text('Bildirimler', style: TextStyle(fontWeight: FontWeight.w900)),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (final b in bildirimler) {
                b.okundu = true;
              }
            }),
            child: const Text('Tümünü okundu say'),
          ),
        ],
      ),
      body: bildirimler.isEmpty
          ? const Center(child: Text('Hiç bildirimin yok 🔔', style: TextStyle(color: soluk)))
          : ListView(children: [for (final b in bildirimler) bildirimSatiri(b)]),
    );
  }

  Widget bildirimSatiri(Bildirim b) => InkWell(
        onTap: () => setState(() => b.okundu = true),
        child: Container(
          color: b.okundu ? null : mercan.withValues(alpha: 0.08),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(children: [
            // avatar ve köşesinde bildirim türü simgesi
            Stack(clipBehavior: Clip.none, children: [
              b.kisi.isEmpty
                  ? Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: sicakGecis),
                      child: const Icon(Icons.school, color: Colors.white),
                    )
                  : KisiAvatari(b.kisi, boyut: 48),
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      color: b.renk, shape: BoxShape.circle, border: Border.all(color: arkaPlan, width: 2)),
                  child: Icon(b.ikon, size: 12, color: Colors.white),
                ),
              ),
            ]),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text.rich(
                  TextSpan(children: [
                    if (b.kisi.isNotEmpty) TextSpan(text: '${b.kisi} ', style: kalin),
                    TextSpan(text: b.metin),
                  ]),
                  style: const TextStyle(height: 1.3),
                ),
                const SizedBox(height: 4),
                Text(b.zaman, style: const TextStyle(color: soluk, fontSize: 12)),
              ]),
            ),
            if (!b.okundu)
              Container(width: 8, height: 8, decoration: const BoxDecoration(color: mercan, shape: BoxShape.circle)),
          ]),
        ),
      );
}
