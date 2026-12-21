import 'package:flutter/material.dart';

// renkler
const arkaPlan = Color(0xFF0B1026);
const kartRengi = Color(0xFF161D3F);
const mercan = Color(0xFFFF6B4A);
const kehribar = Color(0xFFFFB547);
const turkuaz = Color(0xFF2DD4BF);
const lila = Color(0xFFA78BFA);
const soluk = Color(0xFF9AA3C7);

const sicakGecis = LinearGradient(colors: [mercan, kehribar], begin: Alignment.topLeft, end: Alignment.bottomRight);
const kalin = TextStyle(fontWeight: FontWeight.bold);

// demo hesap
const demoEposta = 'demo@ogr.edu.tr';
const demoSifre = '123456';
const kullaniciAdi = 'Demo Öğrenci';
const bolum = 'Bilgisayar Mühendisliği · 3. Sınıf';

String simdikiSaat() {
  final s = DateTime.now();
  return '${s.hour.toString().padLeft(2, '0')}:${s.minute.toString().padLeft(2, '0')}';
}

// bugünün adı (ders programı başlığı için)
String bugununAdi() =>
    const ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar'][DateTime.now().weekday - 1];

ThemeData uygulamaTemasi() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: arkaPlan,
      colorScheme: ColorScheme.fromSeed(
          seedColor: mercan, brightness: Brightness.dark, primary: mercan, surface: arkaPlan),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.08),
        hintStyle: const TextStyle(color: soluk),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
