# Login Özelliği Spesifikasyonu (SPEC)

## 1. Hedef (Goal)
Kullanıcıların e-posta ve şifrelerini kullanarak sisteme güvenli bir şekilde giriş yapmalarını sağlamak.

## 2. Kapsam (Scope)
- **Dahil**:
  - E-posta ve Şifre giriş alanları.
  - Giriş Yap (Login) butonu.
  - Giriş işlemi sırasında yükleniyor (loading) göstergesi.
  - Başarılı/Başarısız giriş durumlarının ele alınması.
  - Firebase Authentication entegrasyonu (altyapı hazırlığı).
- **Hariç**:
  - Kayıt Ol (Register) ekranı (Sonraki feature).
  - Şifremi Unuttum akışı.
  - Sosyal medya (Google/Apple) girişleri.

## 3. UI/UX Gereksinimleri
- **E-posta Alanı**:
  - Placeholder: "E-posta adresiniz"
  - Validasyon: Boş olamaz, geçerli e-posta formatı olmalı.
- **Şifre Alanı**:
  - Placeholder: "Şifreniz"
  - Özellik: Karakterler gizli (obscureText).
  - Validasyon: Boş olamaz, en az 6 karakter.
- **Giriş Butonu**:
  - Metin: "Giriş Yap"
  - Durum: Form geçerli değilse veya yükleniyor ise pasif olabilir (tercihen tıklanıp hata göstermesi).

## 4. Teknik Plan (Clean Architecture)

### Domain Layer (Saf Dart)
Flutter veya Firebase bağımlılığı içermez. İş mantığını tanımlar.
- **Entity**: `UserEntity`
  - Özellikler: `uid`, `email`.
- **Repository Interface**: `AuthRepository`
  - Fonksiyon: `Future<Either<Failure, UserEntity>> login(String email, String password);`
- **Use Case**: `LoginUseCase`
  - Repository'i çağırır.

### Data Layer
Veri kaynakları ve dış dünya ile iletişim.
- **Model**: `UserModel`
  - `UserEntity`'den türetilir (`extends`).
  - `fromJson`, `toJson` ve `fromFirebaseUser` metodlarını içerir.
- **Data Source**: `AuthRemoteDataSource`
  - Firebase Auth SDK'sını kullanır.
  - `signInWithEmailAndPassword` metodunu çağırır.
- **Repository Implementation**: `AuthRepositoryImpl`
  - `AuthRepository` arayüzünü uygular.
  - `AuthRemoteDataSource`'u kullanır ve hataları (Exception) `Failure` nesnelerine dönüştürür.

### Presentation Layer (Flutter)
Kullanıcı arayüzü ve durum yönetimi.
- **BLoC**: `LoginBloc`
  - **Events**:
    - `LoginEmailChanged(String email)`
    - `LoginPasswordChanged(String password)`
    - `LoginSubmitted()`
  - **States**:
    - `LoginInitial`
    - `LoginLoading`
    - `LoginSuccess(UserEntity user)`
    - `LoginFailure(String message)`
- **Page**: `LoginPage`
  - BLoC provider ve listener içerir.
  - UI bileşenlerini (TextFields, Button) barındırır.
