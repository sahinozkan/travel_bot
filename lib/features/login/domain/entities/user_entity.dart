import 'package:equatable/equatable.dart';

/// Kullanıcı varlığını temsil eden entity sınıfı.
/// Clean Architecture'ın Domain katmanında yer alır.
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? displayName;

  const UserEntity({required this.id, required this.email, this.displayName});

  @override
  List<Object?> get props => [id, email, displayName];
}
