import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../ana_sayfa/ana_sayfa.dart';

class GirisEkrani extends StatefulWidget {
  const GirisEkrani({super.key});

  @override
  State<GirisEkrani> createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  final eposta = TextEditingController();
  final sifre = TextEditingController();
  bool sifreGizli = true;
  String hata = '';

  void girisYap() {
    if (eposta.text.trim() == demoEposta && sifre.text == demoSifre) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AnaSayfa()));
    } else {
      setState(() => hata = 'E-posta veya şifre hatalı!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        Image.asset('assets/resimler/giris_kampus.jpg',
            fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: arkaPlan)),
        // resmin alt kısmını koyulaştır ki yazılar okunsun
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, arkaPlan.withValues(alpha: 0.7), arkaPlan],
              stops: const [0.25, 0.55, 0.85],
            ),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('CampusIO', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900)),
                const Text('Kampüsün kalbi tek uygulamada', style: TextStyle(color: Colors.white70, fontSize: 16)),
                const SizedBox(height: 28),
                // buzlu cam görünümlü kart
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      child: Column(children: [
                        TextField(
                          controller: eposta,
                          decoration: const InputDecoration(
                              hintText: 'Üniversite e-postası', prefixIcon: Icon(Icons.alternate_email)),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: sifre,
                          obscureText: sifreGizli,
                          decoration: InputDecoration(
                            hintText: 'Şifre',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() => sifreGizli = !sifreGizli),
                              icon: Icon(sifreGizli ? Icons.visibility_off : Icons.visibility),
                            ),
                          ),
                        ),
                        if (hata.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(hata, style: const TextStyle(color: Color(0xFFFF8A80))),
                          ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: DecoratedBox(
                            decoration:
                                BoxDecoration(gradient: sicakGecis, borderRadius: BorderRadius.circular(16)),
                            child: TextButton(
                              onPressed: girisYap,
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: const Text('Giriş Yap', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
