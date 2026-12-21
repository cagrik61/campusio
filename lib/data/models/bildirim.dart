import 'package:flutter/material.dart';

class Bildirim {
  final String kisi; // boşsa uygulama bildirimi
  final String metin, zaman;
  final IconData ikon;
  final Color renk;
  bool okundu;

  Bildirim(this.kisi, this.metin, this.ikon, this.renk, this.zaman, {this.okundu = false});
}
