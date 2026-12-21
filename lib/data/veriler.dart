import 'package:flutter/material.dart';

import '../core/tema.dart';
import 'models/bildirim.dart';
import 'models/etkinlik.dart';
import 'models/gonderi.dart';
import 'models/hikaye.dart';
import 'models/kulup.dart';
import 'models/sohbet.dart';

// uygulamadaki örnek veriler (veritabanı yok, hepsi burada)
const resimler = 'assets/resimler';

const robotik = Kulup('Robotik Kulübü', Icons.smart_toy, turkuaz);
const muzik = Kulup('Müzik Kulübü', Icons.music_note, Color(0xFFF472B6));
const spor = Kulup('Spor Kulübü', Icons.directions_run, mercan);

List<Etkinlik> etkinlikler = [
  Etkinlik(
      baslik: 'Yapay Zeka Hackathonu',
      gunu: DateTime(2026, 12, 27),
      kulup: 'IEEE Öğrenci Kolu',
      kategori: 'Teknoloji',
      tarih: '27 Aralık Pazar',
      saat: '10:00',
      yer: 'Kütüphane Etkinlik Alanı',
      afis: '$resimler/afis_hackathon.jpg',
      aciklama: '24 saat sürecek yarışmada takımlar yapay zeka destekli kampüs uygulamaları geliştirecek. '
          'İlk üç takıma ödül var, yemek ve kahve bizden!',
      katilimci: 64),
  Etkinlik(
      baslik: 'Yılbaşı Konseri',
      gunu: DateTime(2026, 12, 30),
      kulup: 'Müzik Kulübü',
      kategori: 'Müzik',
      tarih: '30 Aralık Çarşamba',
      saat: '19:00',
      yer: 'Merkez Amfi',
      afis: '$resimler/afis_konser.jpg',
      aciklama: 'Yeni yılı birlikte karşılıyoruz! Kampüs grupları sahnede, akustik setle başlayıp rock ile devam edeceğiz. Giriş ücretsiz.',
      katilimci: 312),
  Etkinlik(
      baslik: 'Kariyer Günü',
      gunu: DateTime(2027, 1, 7),
      kulup: 'Kariyer Merkezi',
      kategori: 'Kariyer',
      tarih: '7 Ocak Perşembe',
      saat: '10:00',
      yer: 'Konferans Salonu',
      afis: '$resimler/afis_kariyer.jpg',
      aciklama: '20den fazla şirket stant açıyor. CV inceleme ve mülakat atölyesi de var, CV\'ni yanında getir.',
      katilimci: 145),
  Etkinlik(
      baslik: 'Kampüs Koşusu 5K',
      gunu: DateTime(2027, 1, 10),
      kulup: 'Spor Kulübü',
      kategori: 'Spor',
      tarih: '10 Ocak Pazar',
      saat: '09:00',
      yer: 'Stadyum Girişi',
      afis: '$resimler/afis_kosu.jpg',
      aciklama: 'Kampüs içinde 5 kilometrelik koşu. Herkes katılabilir, bitiren herkese madalya veriyoruz.',
      katilimci: 128),
];

List<Gonderi> gonderiler = [
  Gonderi('Elif Yılmaz', 'Final haftası başladı, kütüphane 7/24 açık! Gelen olursa 3. kattayız 📚', '12 dk', 48,
      resim: '$resimler/gonderi_kutuphane.jpg',
      yorumlar: [Yorum('Can Öztürk', 'Akşam ben de geliyorum!'), Yorum('Ayşe Şahin', 'Yer tutar mısın? 🙏')]),
  Gonderi('Mert Kaya', 'Kafeteryada bugün mantı günü 😋 Sıra uzamadan yetişin!', '35 dk', 73,
      resim: '$resimler/gonderi_kafeterya.jpg', yorumlar: [Yorum('Zeynep Demir', 'Koşarak geliyorum 🏃‍♀️')]),
  Gonderi('Can Öztürk', 'Hackathon için takım arkadaşı arıyorum, Flutter bilen var mı? 🤖', '1 sa', 21,
      yorumlar: [Yorum('Burak Aydın', 'Ben varım, DM attım!')]),
  Gonderi('Zeynep Demir', 'Akşam kampüs bambaşka güzel 🌙', '2 sa', 120, resim: '$resimler/gonderi_kampus.jpg'),
];

List<Hikaye> hikayeler = [
  Hikaye('Robotik Kulübü', '1 sa', [
    HikayeKarti('Hackathon kayıtları için son gün yarın! 🤖', resim: '$resimler/afis_hackathon.jpg'),
    HikayeKarti('Atölyedeki yeni robot kolumuz hazır 🦾 Cuma herkesi bekliyoruz!'),
  ], kulup: robotik),
  Hikaye('Elif Yılmaz', '2 sa', [HikayeKarti('Final modu: açık 📚☕', resim: '$resimler/gonderi_kutuphane.jpg')]),
  Hikaye('Müzik Kulübü', '3 sa', [
    HikayeKarti('Konser provası tam gaz 🎸', resim: '$resimler/afis_konser.jpg'),
    HikayeKarti('Çarşamba akşamı Merkez Amfi\'de görüşürüz 🎶'),
  ], kulup: muzik),
  Hikaye('Mert Kaya', '4 sa', [HikayeKarti('Mantı sırası bitmiyor 😅', resim: '$resimler/gonderi_kafeterya.jpg')]),
  Hikaye('Spor Kulübü', '5 sa', [HikayeKarti('5K kayıtları açıldı, madalyalar hazır 🏅', resim: '$resimler/afis_kosu.jpg')],
      kulup: spor),
  Hikaye('Zeynep Demir', '6 sa', [HikayeKarti('Bu manzaraya her akşam bakabilirim 🌙', resim: '$resimler/gonderi_kampus.jpg')]),
];

List<Bildirim> bildirimler = [
  Bildirim('Elif Yılmaz', 'gönderini beğendi.', Icons.favorite, mercan, '5 dk'),
  Bildirim('Can Öztürk', 'sana mesaj gönderdi: "Hackathon takımına var mısın?"', Icons.chat_bubble, turkuaz, '18 dk'),
  Bildirim('', 'Yapay Zeka Hackathonu yakında başlıyor, kaydını unutma! 🤖', Icons.event, kehribar, '1 sa'),
  Bildirim('Zeynep Demir', 'seni takip etmeye başladı.', Icons.person_add, lila, '3 sa', okundu: true),
  Bildirim('Mert Kaya', 'hikayeni beğendi.', Icons.favorite, mercan, 'Dün', okundu: true),
  Bildirim('', 'Kütüphane final haftası boyunca 7/24 açık.', Icons.campaign, turkuaz, 'Dün', okundu: true),
];

void bildirimEkle(String metin, IconData ikon, Color renk) =>
    bildirimler.insert(0, Bildirim('', metin, ikon, renk, 'şimdi'));

// etkinliğe katılınca hatırlatma bildirimi de düşsün
void etkinligeKatil(Etkinlik e) {
  e.katilDegistir();
  if (e.katildim) {
    bildirimEkle('${e.baslik} etkinliğine katıldın. Başlamadan önce hatırlatacağız ⏰', Icons.event_available, turkuaz);
  }
}

// bugünkü ders programı (saat, ders, sınıf)
const dersler = [
  ('09:00', 'Veri Yapıları', 'B-201'),
  ('11:00', 'Mobil Programlama', 'Lab-3'),
  ('13:30', 'Olasılık', 'A-105'),
  ('15:30', 'İngilizce', 'C-012'),
];

List<Sohbet> sohbetler = [
  Sohbet('Kampüs Genel', [
    Mesaj('Elif Yılmaz', 'Herkese merhaba! 👋', '09:12'),
    Mesaj('Mert Kaya', 'Bu akşam maç var, gelen var mı?', '09:30'),
    Mesaj('Zeynep Demir', 'Konser biletleri öğrenci işlerinde 🎶', '09:41'),
  ], grup: true, uyeSayisi: 245, okunmamis: 3),
  Sohbet('Elif Yılmaz', [
    Mesaj(kullaniciAdi, 'Ders notlarını atabilir misin?', '11:15'),
    Mesaj('Elif Yılmaz', 'Notları attım, baktın mı? 📄', '11:20'),
  ], cevrimici: true, okunmamis: 1),
  Sohbet('Hackathon Takımı', [
    Mesaj('Can Öztürk', 'Fikir: kampüs için yemekhane sırası tahmini 🤔', '10:05'),
    Mesaj(kullaniciAdi, 'Bence harika, ben arayüzü yaparım!', '10:10'),
  ], grup: true, uyeSayisi: 4),
  Sohbet('Mert Kaya', [
    Mesaj(kullaniciAdi, 'Maç kaçta başlıyor?', 'Dün'),
    Mesaj('Mert Kaya', "Saat 7'de, kapıda buluşalım ⚽", 'Dün'),
  ], cevrimici: true),
  Sohbet('Ayşe Şahin', [Mesaj('Ayşe Şahin', 'Konsere birlikte gidelim mi? 🎸', 'Dün')]),
];

const cevrimiciKisiler = ['Elif Yılmaz', 'Mert Kaya', 'Can Öztürk', 'Zeynep Demir', 'Ayşe Şahin', 'Burak Aydın'];
