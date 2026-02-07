// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/domain/usecases/register_usecase.dart' as _i941;
import '../../features/auth/presentation/bloc/register/register_bloc.dart'
    as _i210;
import '../../features/login/data/datasources/auth_remote_data_source.dart'
    as _i1029;
import '../../features/login/data/repositories/auth_repository_impl.dart'
    as _i220;
import '../../features/login/domain/repositories/auth_repository.dart' as _i268;
import '../../features/login/domain/usecases/login_usecase.dart' as _i420;
import '../../features/login/presentation/bloc/login_bloc.dart' as _i664;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i1029.AuthRemoteDataSource>(
      () => _i1029.AuthRemoteDataSourceImpl(
        firebaseAuth: gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.lazySingleton<_i268.AuthRepository>(
      () => _i220.AuthRepositoryImpl(
        remoteDataSource: gh<_i1029.AuthRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i941.RegisterUseCase>(
      () => _i941.RegisterUseCase(gh<_i268.AuthRepository>()),
    );
    gh.lazySingleton<_i420.LoginUseCase>(
      () => _i420.LoginUseCase(gh<_i268.AuthRepository>()),
    );
    gh.factory<_i664.LoginBloc>(
      () => _i664.LoginBloc(gh<_i420.LoginUseCase>()),
    );
    gh.factory<_i210.RegisterBloc>(
      () => _i210.RegisterBloc(gh<_i941.RegisterUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
