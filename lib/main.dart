// CampusIO - üniversite öğrencileri için kampüs sosyal ağı
// demo hesap: demo@ogr.edu.tr / 123456

import 'package:flutter/material.dart';

import 'core/tema.dart';
import 'features/giris/giris_ekrani.dart';

void main() => runApp(const CampusApp());

class CampusApp extends StatelessWidget {
  const CampusApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CampusIO',
        debugShowCheckedModeBanner: false,
        theme: uygulamaTemasi(),
        home: const GirisEkrani(),
      );
}
