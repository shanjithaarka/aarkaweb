import 'package:aarkaweb/core/app_bloc.dart';
import 'package:aarkaweb/core/commons/router.dart';
import 'package:aarkaweb/core/contact/contact_page_bloc.dart';
import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart';
import 'package:aarkaweb/di/injection.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

Future<void> main() async {
  await configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  setUrlStrategy(PathUrlStrategy());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppBloc>(
          create: (BuildContext context) => getIt<AppBloc>(),
        ),
        BlocProvider<HomeBloc>(
          create:
              (BuildContext context) =>
                  getIt<HomeBloc>()..add(const InitEvent()),
        ),
        BlocProvider<ContactPageBloc>(
          create: (BuildContext context) => getIt<ContactPageBloc>(),
        ),
      ],
      child: BlocBuilder<AppBloc, AppState>(
        buildWhen:
            (previous, current) => previous.isDarkMode != current.isDarkMode,
        builder:
            (BuildContext context, AppState state) => MaterialApp.router(
              title: 'A A R K A',
              theme: FlexThemeData.light(scheme: FlexScheme.deepBlue),
              // AppTheme.lightTheme,
              themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              darkTheme: FlexThemeData.dark(scheme: FlexScheme.deepBlue),
              routerConfig: router,
            ),
      ),
    );
  }
}
