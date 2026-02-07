import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import '../models/user_model.dart';
import '../../../../core/error/failures.dart';

/// Uzak veri kaynağı (Firebase) ile iletişimi yöneten arayüz.
abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithEmail(String email, String password);
  Future<void> signOut();
  Future<void> createUserWithEmailAndPassword(String email, String password);
}

/// AuthRemoteDataSource arayüzünün Firebase implementasyonu.
@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;

  AuthRemoteDataSourceImpl({required this.firebaseAuth});

  @override
  Future<UserModel> signInWithEmail(String email, String password) async {
    try {
      final UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      if (userCredential.user == null) {
        throw ServerFailure(); // Kullanıcı null ise sunucu hatası fırlat
      }

      return UserModel.fromFirebaseUser(userCredential.user!);
    } on FirebaseAuthException {
      // Firebase'e özgü hataları yakala ve ServerFailure'a (veya özel bir hataya) dönüştür
      throw ServerFailure();
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await firebaseAuth.signOut();
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<void> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException {
      throw ServerFailure();
    } catch (e) {
      throw ServerFailure();
    }
  }
}
