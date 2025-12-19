// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../controllers/auth/auth_ctrl.dart' as _i949;
import '../controllers/dash/dash_ctrl.dart' as _i235;
import '../provider/network/dio/dio_client.dart' as _i1030;
import '../repository/auth/contracts/auth_repo.dart' as _i918;
import '../repository/auth/repository/auth_api_repo.dart' as _i1009;
import '../repository/dash/contract/dash_repo.dart' as _i185;
import '../repository/dash/repository/dash_api_repo.dart' as _i394;
import 'modules/dio_api_client.dart' as _i274;

const String _dev = 'dev';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initGetIt({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i1030.DioClient>(
      () => networkModule.getDebugDioClient(),
      registerFor: {_dev},
    );
    gh.lazySingleton<_i185.DashRepo>(
      () => _i394.DashApiRepo(gh<_i1030.DioClient>()),
    );
    gh.factory<_i235.DashCtrl>(() => _i235.DashCtrl(gh<_i185.DashRepo>()));
    gh.lazySingleton<_i918.AuthRepo>(
      () => _i1009.AuthApiRepo(gh<_i1030.DioClient>()),
    );
    gh.factory<_i949.AuthCtrl>(() => _i949.AuthCtrl(gh<_i918.AuthRepo>()));
    return this;
  }
}

class _$NetworkModule extends _i274.NetworkModule {}
