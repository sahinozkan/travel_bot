# TravelBot - Proje Anayasası (Hoca Onaylı v1.0)

## 1. Vizyon & Metodoloji
TravelBot, hocamızın rehberliğinde **Spec-Driven Development (SDD)** metodolojisi kullanılarak inşa edilmektedir.
- **Süreç:** Constitution (Anayasa) -> Specify (Niyet) -> Plan (Strateji) -> Tasks (Operasyon) -> Implement (İcra).
- **Rehber:** Tüm süreçlerde hocanın paylaştığı "TravelBot Geliştirme Yol Haritası" ana referanstır.

## 2. Teknik Gereksinimler & Teknoloji Yığını
- **Flutter Sürümü:** En az **3.38.6** veya daha yeni bir sürüm kullanılacaktır.
- **Durum Yönetimi:** Flutter BLoC kullanılacak.
- **Mimari:** Clean Architecture (Feature-first structure).
- **IDE:** VS Code (Antigravity entegrasyonu ile).
- **Test Cihazı:** Fiziksel Android cihaz (scrcpy/Vysor ile kontrol).

## 3. Mimari Katman Kuralları
- **Presentation:** UI elemanları ve BLoC'lar burada yer alır.
- **Domain:** Saf Dart kodları (Entities, UseCases). Flutter bağımlılığı yasaktır.
- **Data:** API servisleri ve Repository implementasyonları burada bulunur.

## 4. Kayıt ve Onay Sistemi
- **Review-driven:** Agent, her kod yazımından veya paket eklemesinden önce kullanıcıdan (Şahin) onay alacaktır.