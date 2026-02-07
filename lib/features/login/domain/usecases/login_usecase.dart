import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Giriş yapma iş mantığını içeren UseCase sınıfı.
/// Domain katmanında yer alır ve yalnızca [AuthRepository]'ye bağımlıdır.
@lazySingleton
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// UseCase'in çalıştırıldığı metot.
  /// [email] ve [password] alarak repository üzerinden giriş işlemini tetikler.
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    return await repository.signInWithEmail(email, password);
  }
}
