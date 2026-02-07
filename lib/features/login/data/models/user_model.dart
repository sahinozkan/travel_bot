import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';

/// UserEntity'yi genişleten ve veri katmanında kullanılan model sınıfı.
/// Firebase User nesnesinden dönüşüm işlemlerini içerir.
class UserModel extends UserEntity {
  const UserModel({required super.id, required super.email, super.displayName});

  /// Firebase User nesnesinden UserModel oluşturur.
  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      id: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
    );
  }
}
