import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

/// Kimlik doğrulama işlemleri için arayüz (repository) tanımı.
/// Domain katmanında yer alır ve veri kaynaklarından bağımsızdır.
abstract class AuthRepository {
  /// E-posta ve şifre ile giriş yapma işlemi.
  /// Başarılı olursa [UserEntity], başarısız olursa [Failure] döner.
  Future<Either<Failure, UserEntity>> signInWithEmail(
    String email,
    String password,
  );

  /// Çıkış yapma işlemi.
  Future<void> signOut();

  /// Kayıt olma işlemi.
  Future<Either<Failure, void>> register(String email, String password);
}
