import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/sohbet.dart';
import '../../data/veriler.dart';
import 'sohbet_ekrani.dart';

class MesajlarSayfasi extends StatefulWidget {
  const MesajlarSayfasi({super.key});

  @override
  State<MesajlarSayfasi> createState() => _MesajlarSayfasiState();
}

class _MesajlarSayfasiState extends State<MesajlarSayfasi> {
  String arama = '';

  @override
  Widget build(BuildContext context) {
    final liste = sohbetler.where((s) => s.ad.toLowerCase().contains(arama.toLowerCase())).toList();
    return SafeArea(
      child: ListView(children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Text('Mesajlar', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onChanged: (y) => setState(() => arama = y),
            decoration: const InputDecoration(hintText: 'Sohbet ara...', prefixIcon: Icon(Icons.search)),
          ),
        ),
        const BolumBasligi('Çevrimiçi'),
        SizedBox(
          height: 84,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              for (final kisi in cevrimiciKisiler)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(children: [
                    Stack(children: [
                      KisiAvatari(kisi, boyut: 56),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                              color: turkuaz, shape: BoxShape.circle, border: Border.all(color: arkaPlan, width: 3)),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 4),
                    Text(kisi.split(' ')[0], style: const TextStyle(fontSize: 12, color: soluk)),
                  ]),
                ),
            ],
          ),
        ),
        const BolumBasligi('Son Sohbetler'),
        if (liste.isEmpty) const Center(child: Text('Sohbet bulunamadı 🔍', style: TextStyle(color: soluk))),
        for (final s in liste) sohbetSatiri(s),
      ]),
    );
  }

  Widget sohbetSatiri(Sohbet s) {
    final son = s.mesajlar.last;
    var onEk = '';
    if (son.yazan == kullaniciAdi) {
      onEk = 'Sen: ';
    } else if (s.grup) {
      onEk = '${son.yazan.split(' ')[0]}: ';
    }
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: sohbetAvatari(s, 52),
      title: Text(s.ad, style: kalin, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(onEk + son.metin,
          maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: soluk)),
      trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(son.saat, style: TextStyle(fontSize: 12, color: s.okunmamis > 0 ? mercan : soluk)),
        const SizedBox(height: 6),
        if (s.okunmamis > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(gradient: sicakGecis, borderRadius: BorderRadius.circular(10)),
            child: Text('${s.okunmamis}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ),
      ]),
      onTap: () async {
        setState(() => s.okunmamis = 0);
        await Navigator.push(context, MaterialPageRoute(builder: (_) => SohbetEkrani(sohbet: s)));
        if (mounted) setState(() {}); // geri gelince son mesaj güncellensin
      },
    );
  }
}
