import 'package:equatable/equatable.dart';

/// Hata yönetimi için temel Failure sınıfı.
abstract class Failure extends Equatable {
  @override
  List<Object> get props => [];
}

class ServerFailure extends Failure {}

class CacheFailure extends Failure {}
