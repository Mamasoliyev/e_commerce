import 'package:e_commerce/core/di/injection.dart';
import 'package:e_commerce/features/home_page/presentations/pages/home_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/splash_page.dart';
import 'package:e_commerce/firebase_options.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/bloc/theme_bloc/app_theme_cubit.dart';
import 'core/bloc/theme_bloc/app_theme_state.dart';
import 'core/bloc/bloc_scope.dart';
import 'core/di/injection.dart' as di;
import 'core/locale/supported_locales.dart';
import 'core/style/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    EasyLocalization(
      supportedLocales: SupportedLocales.locales,
      path: "assets/translations",
      saveLocale: true,
      fallbackLocale: SupportedLocales.uzLocal,
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocScope(
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) => MaterialApp(
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          themeMode: state.themeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: HomePage(),
        ),
      ),
    );
  }
}