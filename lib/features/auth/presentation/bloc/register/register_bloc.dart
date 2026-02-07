import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/usecases/register_usecase.dart';

part 'register_event.dart';
part 'register_state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterBloc(this.registerUseCase) : super(RegisterInitial()) {
    on<RegisterButtonPressed>((event, emit) async {
      emit(RegisterLoading());
      final result = await registerUseCase(event.email, event.password);
      result.fold(
        (failure) => emit(
          const RegisterFailure(message: "Kayıt Başarısız: Sunucu Hatası"),
        ),
        (_) => emit(RegisterSuccess()),
      );
    });
  }
}
