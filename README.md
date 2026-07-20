# 📚 Mini Kitap Kataloğu Uygulaması

## Proje Adı

Mini Kitap Kataloğu Uygulaması

---

## Proje Açıklaması

Mini Kitap Kataloğu Uygulaması, Flutter eğitimi kapsamında geliştirilmiş temel seviyede bir mobil uygulamadır.

Bu uygulamada kullanıcı giriş ekranı, kitapların listelenmesi, kitap arama, kitap detaylarını görüntüleme ve kitapları okuma listesine ekleme işlemleri gerçekleştirilmektedir. Kullanıcı adı sayfalar arasında Route Arguments kullanılarak aktarılmakta ve okuma listesi SharedPreferences ile cihaz üzerinde saklanmaktadır.

Proje; Flutter'ın temel widget yapısı, sayfa geçişleri, JSON veri işleme, GridView ile listeleme ve yerel veri saklama konularını uygulamalı olarak göstermek amacıyla geliştirilmiştir.

---

## Kullanılan Flutter Sürümü

- Flutter 3.44.6 (Stable)
- Dart 3.12.2
- DevTools 2.57.0

---

## Kullanılan Teknolojiler

- Flutter
- Dart
- HTTP
- SharedPreferences
- Open Library API

---

## Proje Özellikleri

- Kullanıcı giriş ekranı
- Sayfalar arası veri aktarımı (Route Arguments)
- API üzerinden kitap listeleme
- Kitap arama özelliği
- GridView ile kitap kartlarının listelenmesi
- Kitap detay sayfası
- Okuma listesine kitap ekleme
- Okuma listesini görüntüleme
- Okuma listesinden kitap silme
- SharedPreferences ile yerel veri saklama

---

## Proje Klasör Yapısı

```text
lib/
├── components/
│   └── book_card.dart
├── models/
│   └── book_model.dart
├── services/
│   ├── api_service.dart
│   └── shared_preferences_service.dart
├── views/
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── book_detail_screen.dart
│   └── reading_list_screen.dart
└── main.dart
```

---

## Çalıştırma Adımları

1. Projeyi GitHub reposundan bilgisayarınıza indirin veya klonlayın.
2. Projeyi Visual Studio Code veya Android Studio ile açın.
3. Terminal üzerinden aşağıdaki komutu çalıştırarak gerekli paketleri yükleyin.

```bash
flutter pub get
```

4. Android Emulator veya fiziksel Android cihazı başlatın.
5. Terminal üzerinden aşağıdaki komutu çalıştırarak uygulamayı başlatın.

```bash
flutter run
```

---

## Veri Kaynağı

Bu projede kitap verileri Open Library API kullanılarak alınmaktadır.

https://openlibrary.org/search.json?q=book&limit=30

---

## Ekran Görüntüleri

Projeye ait ekran görüntüleri GitHub reposundaki **screenshots** klasöründe bulunmaktadır.

- Giriş Ekranı
- Ana Sayfa
- Kitap Detay Sayfası
- Okuma Listesi

---

## Geliştirici

**Serkan Ak**

İstanbul Aydın Üniversitesi

Yazılım Mühendisliği

Flutter Eğitim Projesi