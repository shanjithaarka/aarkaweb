import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

final getIt = GetIt.instance;
@injectableInit
Future<void> configureDependencies() async {
  // Register ApiService as a singleton
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.init();
}
