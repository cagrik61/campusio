import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/widgets/resimler.dart';
import '../../data/models/hikaye.dart';
import '../../data/models/sohbet.dart';
import '../../data/veriler.dart';

// kişi ise profil resmi, kulüp ise kulübün simgesi
Widget hikayeAvatari(Hikaye h, double boyut) {
  final k = h.kulup;
  if (k == null) return KisiAvatari(h.sahip, boyut: boyut);
  return Container(
    width: boyut,
    height: boyut,
    decoration: BoxDecoration(shape: BoxShape.circle, color: k.renk.withValues(alpha: 0.25)),
    child: Icon(k.ikon, color: k.renk, size: boyut * 0.5),
  );
}

// instagram gibi tam ekran hikaye görüntüleyici
class HikayeEkrani extends StatefulWidget {
  final int baslangic;
  const HikayeEkrani({super.key, required this.baslangic});

  @override
  State<HikayeEkrani> createState() => _HikayeEkraniState();
}

class _HikayeEkraniState extends State<HikayeEkrani> with SingleTickerProviderStateMixin {
  late int kisi;
  int sayfa = 0;
  bool begendim = false;
  final cevap = TextEditingController();
  late final AnimationController sure;

  @override
  void initState() {
    super.initState();
    kisi = widget.baslangic;
    // her sayfa 5 saniye, bitince sıradakine geç
    sure = AnimationController(vsync: this, duration: const Duration(seconds: 5))
      ..addStatusListener((durum) {
        if (durum == AnimationStatus.completed) ileri();
      })
      ..forward();
  }

  @override
  void dispose() {
    sure.dispose();
    cevap.dispose();
    super.dispose();
  }

  void ileri() {
    final h = hikayeler[kisi];
    if (sayfa < h.kartlar.length - 1) {
      setState(() => sayfa++);
    } else if (kisi < hikayeler.length - 1) {
      setState(() {
        kisi++;
        sayfa = 0;
        begendim = false;
      });
    } else {
      Navigator.pop(context);
      return;
    }
    sure.forward(from: 0);
  }

  void geri() {
    if (sayfa > 0) {
      setState(() => sayfa--);
    } else if (kisi > 0) {
      setState(() {
        kisi--;
        sayfa = 0;
      });
    }
    sure.forward(from: 0);
  }

  void cevapla(String yazi) {
    if (yazi.trim().isEmpty) return;
    // o kişiyle sohbet varsa mesaj olarak ekle
    final sohbet = sohbetler.where((s) => s.ad == hikayeler[kisi].sahip);
    if (sohbet.isNotEmpty) {
      sohbet.first.mesajlar.add(Mesaj(kullaniciAdi, 'Hikayene yanıt: ${yazi.trim()}', simdikiSaat()));
    }
    cevap.clear();
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mesajın gönderildi 💬')));
    sure.forward();
  }

  @override
  Widget build(BuildContext context) {
    final h = hikayeler[kisi];
    h.goruldu = true;
    final kart = h.kartlar[sayfa];

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        // ekranın solu geri, sağı ileri; basılı tutunca durur
        onTapUp: (d) {
          if (d.globalPosition.dx < MediaQuery.sizeOf(context).width / 3) {
            geri();
          } else {
            ileri();
          }
        },
        onLongPressStart: (_) => sure.stop(),
        onLongPressEnd: (_) => sure.forward(),
        child: Stack(fit: StackFit.expand, children: [
          Container(
            decoration: BoxDecoration(
              gradient: kart.resim == null
                  ? sicakGecis
                  : LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [h.kulup?.renk.withValues(alpha: 0.4) ?? const Color(0xFF2A1F5C), arkaPlan],
                    ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                if (kart.resim != null) ...[
                  ClipRRect(borderRadius: BorderRadius.circular(20), child: Resim(kart.resim!)),
                  const SizedBox(height: 24),
                ],
                Text(
                  kart.yazi,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: kart.resim == null ? 30 : 22,
                    fontWeight: FontWeight.bold,
                    shadows: const [Shadow(blurRadius: 8, color: Colors.black54)],
                  ),
                ),
              ]),
            ),
          ),
          // üstte ilerleme çubukları ve kimin hikayesi olduğu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Row(children: [
                  for (var i = 0; i < h.kartlar.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: AnimatedBuilder(
                          animation: sure,
                          builder: (context, _) => LinearProgressIndicator(
                            value: i < sayfa ? 1 : (i == sayfa ? sure.value : 0),
                            minHeight: 3,
                            color: Colors.white,
                            backgroundColor: Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  hikayeAvatari(h, 36),
                  const SizedBox(width: 10),
                  Text(h.sahip == kullaniciAdi ? 'Hikayen' : h.sahip, style: kalin),
                  const SizedBox(width: 8),
                  Text(h.zaman, style: const TextStyle(color: Colors.white70)),
                  const Spacer(),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                ]),
              ]),
            ),
          ),
          // altta cevap yazma
          if (h.sahip != kullaniciAdi)
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: SafeArea(
                child: Row(children: [
                  Expanded(
                    child: TextField(
                      controller: cevap,
                      onTap: () => sure.stop(),
                      onSubmitted: cevapla,
                      decoration: const InputDecoration(hintText: 'Mesaj gönder...', fillColor: Colors.black38),
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => begendim = !begendim),
                    icon: Icon(begendim ? Icons.favorite : Icons.favorite_border,
                        color: begendim ? mercan : Colors.white, size: 30),
                  ),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}
