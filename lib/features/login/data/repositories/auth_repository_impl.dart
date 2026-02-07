import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

/// Domain katmanındaki [AuthRepository] arayüzünün Data katmanındaki implementasyonu.
/// [AuthRemoteDataSource] kullanarak verileri yönetir.
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail(
    String email,
    String password,
  ) async {
    try {
      final userModel = await remoteDataSource.signInWithEmail(email, password);
      return Right(userModel);
    } on ServerFailure {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await remoteDataSource.signOut();
    } on ServerFailure {
      // Çıkış yaparken hata olsa bile kullanıcıyı uyarabiliriz veya loglayabiliriz.
      // Şimdilik sadece hatayı yutuyoruz veya yönetiyoruz.
    }
  }

  @override
  Future<Either<Failure, void>> register(String email, String password) async {
    try {
      await remoteDataSource.createUserWithEmailAndPassword(email, password);
      return const Right(null);
    } on ServerFailure {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
