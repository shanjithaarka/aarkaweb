// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aarkaweb/core/app_bloc.dart' as _i217;
import 'package:aarkaweb/core/commons/ad_manager.dart' as _i30;
import 'package:aarkaweb/core/contact/contact_page_bloc.dart' as _i358;
import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart' as _i84;
import 'package:aarkaweb/services/api_service.dart' as _i850;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i850.ApiService>(() => _i850.ApiService());
    gh.factory<_i84.HomeBloc>(() => _i84.HomeBloc(gh<_i850.ApiService>()));
    gh.singleton<_i30.AdManager>(() => _i30.AdManager(gh<_i850.ApiService>()));
    gh.factory<_i358.ContactPageBloc>(
      () => _i358.ContactPageBloc(gh<_i850.ApiService>()),
    );
    gh.factory<_i217.AppBloc>(
      () => _i217.AppBloc(gh<_i850.ApiService>(), gh<_i30.AdManager>()),
    );
    return this;
  }
}
