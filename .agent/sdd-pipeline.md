# SDD İş Akışı (Spec-Driven Development)

Bu iş akışı, özelliklerin ve değişikliklerin TravelBot'a nasıl ekleneceğini yönetir.

## Faz 1: Spesifikasyon (Spec)
Kodlama başlamadan önce bir spesifikasyon oluşturulmalı veya güncellenmelidir.
1. **Hedefi Tanımla**: Özellik nedir? Hangi sorunu çözüyor?
2. **Kapsamı Tanımla**: Neler kapsam dahilinde, neler kapsam dışı?
3. **Mimari Taslak**:
   - **Domain**: Gerekli Varlıkları (Entities) ve Kullanım Durumlarını (Use Cases) tanımla.
   - **Data**: Veri Modellerini ve API/Depolama ihtiyaçlarını tanımla.
   - **Presentation**: UI durumlarını (BLoC State) ve Olayları (Events) tanımla.

## Faz 2: Gözden Geçirme (Review)
- Spesifikasyonu `CONSTITUTION.md` (Anayasa) ile doğrula.
- Clean Architecture'a uygunluğunu sağla.
- Olası durum yönetimi çakışmalarını kontrol et.

## Faz 3: Uygulama (Implementation)
Uygulamayı kesin katman sırasına göre gerçekleştir:
1. **Domain Katmanı**: Varlıkları, Depo Arayüzlerini ve Kullanım Durumlarını uygula. (Saf Dart).
2. **Data Katmanı**: Modelleri, Veri Kaynaklarını ve Depo Uygulamalarını gerçekleştir.
3. **Presentation Katmanı**: BLoC/Cubit'i ve genel UI bileşenlerini uygula.
4. **Entegrasyon**: Arayüzü BLoC'a bağla.

## Faz 4: Doğrulama (Verification)
- Uygulamanın Spesifikasyonla eşleştiğini doğrula.
- Tüm testlerin geçtiğinden emin ol.
