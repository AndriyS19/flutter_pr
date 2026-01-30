// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../ui/bloc/contact_bloc.dart' as _i104;
import '../ui/bloc/deal_bloc.dart' as _i639;
import '../ui/bloc/deals_bloc.dart' as _i521;
import '../ui/util/server_error_cubit.dart' as _i242;
import 'api/heimwatt_api_client.dart' as _i896;
import 'register_module.dart' as _i291;
import 'services/city_search_service.dart' as _i619;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i619.CitySearchService>(() => _i619.CitySearchService());
    gh.singleton<_i242.ServerErrorCubit>(() => _i242.ServerErrorCubit());
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.singleton<_i896.HeimwattApiClient>(
      () => _i896.HeimwattApiClient(gh<_i361.Dio>()),
    );
    gh.singleton<_i104.ContactBloc>(
      () => _i104.ContactBloc(gh<_i896.HeimwattApiClient>()),
    );
    gh.singleton<_i639.DealBloc>(
      () => _i639.DealBloc(gh<_i896.HeimwattApiClient>()),
    );
    gh.singleton<_i521.DealsBloc>(
      () => _i521.DealsBloc(gh<_i896.HeimwattApiClient>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
