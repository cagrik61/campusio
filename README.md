# CampusIO

Üniversite öğrencileri için kampüs sosyal ağı (Flutter).

**Demo hesap:** `demo@ogr.edu.tr` / `123456`

## Ekranlar
- **Giriş:** kampüs manzaralı giriş ekranı
- **Akış:** hikayeler, bugünkü dersler, öne çıkan etkinlikler, gönderi paylaşma, beğenme, yorum ve kaydetme
- **Bildirimler:** zile tıklayınca açılır, okunmamışlar işaretli
- **Etkinlikler:** kategori filtresi, etkinlik detayı, geri sayım, takvime ekleme, etkinliğe katılma
- **Mesajlar:** çevrimiçi arkadaşlar, grup ve birebir sohbetler
- **Profil:** istatistikler, katılınan etkinlikler, ilgi alanları

## Çalıştırma
- `CALISTIR.bat` dosyasına çift tıkla, uygulama Edge'de `localhost:8080` adresinde açılır.
- Android Studio'da: File → Open → bu klasör, sonra telefon ya da emülatör seçip ▶ Run.

## Klasör yapısı
```
lib/
├── main.dart
├── core/            tema, renkler, ortak widget'lar
├── data/            modeller ve örnek veriler
└── features/        her ekran kendi klasöründe
assets/resimler/     afişler, gönderi görselleri, avatarlar
```
