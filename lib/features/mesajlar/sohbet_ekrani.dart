import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/sohbet.dart';

class SohbetEkrani extends StatefulWidget {
  final Sohbet sohbet;
  const SohbetEkrani({super.key, required this.sohbet});

  @override
  State<SohbetEkrani> createState() => _SohbetEkraniState();
}

class _SohbetEkraniState extends State<SohbetEkrani> {
  final mesaj = TextEditingController();

  void gonder() {
    if (mesaj.text.trim().isEmpty) return;
    setState(() => widget.sohbet.mesajlar.add(Mesaj(kullaniciAdi, mesaj.text.trim(), simdikiSaat())));
    mesaj.clear();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.sohbet;
    final durum = s.grup ? '${s.uyeSayisi} üye' : (s.cevrimici ? 'çevrimiçi' : 'son görülme bugün');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kartRengi,
        titleSpacing: 0,
        title: Row(children: [
          sohbetAvatari(s, 40),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.ad, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text(durum, style: TextStyle(fontSize: 12, color: s.cevrimici ? turkuaz : soluk)),
            ]),
          ),
        ]),
        actions: [
          IconButton(icon: const Icon(Icons.videocam_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.call_outlined), onPressed: () {}),
        ],
      ),
      body: Column(children: [
        Expanded(
          // ters çevirdim ki yeni mesajlar altta görünsün
          child: ListView(
            reverse: true,
            padding: const EdgeInsets.all(14),
            children: [for (final m in s.mesajlar.reversed) balon(m, s.grup)],
          ),
        ),
        Container(
          color: kartRengi,
          padding: const EdgeInsets.all(10),
          child: SafeArea(
            top: false,
            child: Row(children: [
              IconButton(icon: const Icon(Icons.add_photo_alternate_outlined, color: soluk), onPressed: () {}),
              Expanded(
                child: TextField(
                  controller: mesaj,
                  onSubmitted: (_) => gonder(),
                  decoration: const InputDecoration(hintText: 'Mesaj yaz...'),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: const BoxDecoration(gradient: sicakGecis, shape: BoxShape.circle),
                child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: gonder),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget balon(Mesaj m, bool grup) {
    final benim = m.yazan == kullaniciAdi;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: benim ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!benim) ...[KisiAvatari(m.yazan, boyut: 30), const SizedBox(width: 8)],
          Flexible(
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
              decoration: BoxDecoration(
                gradient: benim ? sicakGecis : null,
                color: benim ? null : kartRengi,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(benim ? 20 : 4),
                  bottomRight: Radius.circular(benim ? 4 : 20),
                ),
              ),
              child: Column(crossAxisAlignment: benim ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
                if (!benim && grup)
                  Text(m.yazan, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: kehribar)),
                Text(m.metin, style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 3),
                Text(m.saat, style: TextStyle(fontSize: 10, color: benim ? Colors.white70 : soluk)),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
