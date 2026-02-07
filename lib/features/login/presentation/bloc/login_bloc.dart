import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/login_usecase.dart';
import 'login_event.dart';
import 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;

  LoginBloc(this.loginUseCase) : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());
      final result = await loginUseCase(
        email: event.email,
        password: event.password,
      );
      result.fold(
        (failure) => emit(
          LoginFailure(message: 'Giriş Başarısız: Sunucu Hatası'),
        ), // Basit hata mesajı
        (user) => emit(LoginSuccess(user: user)),
      );
    });
  }
}
