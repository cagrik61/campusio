import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/gonderi.dart';

Future<void> yorumlariAc(BuildContext context, Gonderi g) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: kartRengi,
      builder: (_) => Yorumlar(gonderi: g),
    );

class Yorumlar extends StatefulWidget {
  final Gonderi gonderi;
  const Yorumlar({super.key, required this.gonderi});

  @override
  State<Yorumlar> createState() => _YorumlarState();
}

class _YorumlarState extends State<Yorumlar> {
  final yorum = TextEditingController();

  void gonder() {
    if (yorum.text.trim().isEmpty) return;
    setState(() => widget.gonderi.yorumlar.add(Yorum(kullaniciAdi, yorum.text.trim())));
    yorum.clear();
  }

  @override
  Widget build(BuildContext context) {
    final liste = widget.gonderi.yorumlar;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(children: [
          Text('Yorumlar (${liste.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(color: Colors.white12),
          Expanded(
            child: liste.isEmpty
                ? const Center(child: Text('İlk yorumu sen yap! 💬', style: TextStyle(color: soluk)))
                : ListView(children: [
                    for (final y in liste)
                      ListTile(
                        leading: KisiAvatari(y.yazar, boyut: 38),
                        title: Text(y.yazar, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        subtitle: Text(y.metin, style: const TextStyle(color: Colors.white70)),
                      ),
                  ]),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: yorum,
                    onSubmitted: (_) => gonder(),
                    decoration: const InputDecoration(hintText: 'Yorum ekle...'),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(gradient: sicakGecis, shape: BoxShape.circle),
                  child: IconButton(onPressed: gonder, icon: const Icon(Icons.send, color: Colors.white)),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
