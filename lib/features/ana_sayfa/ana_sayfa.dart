import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../akis/akis_sayfasi.dart';
import '../etkinlikler/etkinlikler_sayfasi.dart';
import '../mesajlar/mesajlar_sayfasi.dart';
import '../profil/profil_sayfasi.dart';

// alt menüsü olan ana sayfa
class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  int secili = 0;
  final sayfalar = const [AkisSayfasi(), EtkinliklerSayfasi(), MesajlarSayfasi(), ProfilSayfasi()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: sayfalar[secili],
      bottomNavigationBar: NavigationBar(
        backgroundColor: kartRengi,
        indicatorColor: mercan.withValues(alpha: 0.25),
        selectedIndex: secili,
        onDestinationSelected: (i) => setState(() => secili = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Akış'),
          NavigationDestination(
              icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Etkinlikler'),
          NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Mesajlar'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
