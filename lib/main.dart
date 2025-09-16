// import 'package:e_commerce/firebase_options.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// import 'my_app.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   runApp(const MyApp());
// }




import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:redder/core/app/bloc/bloc_scope.dart';
import 'package:redder/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:redder/core/app/bloc/theme_bloc/theme_state.dart';
import 'package:redder/core/app/injection/injection_container.dart';
import 'package:redder/core/app/resources/locales/supported_locales.dart';
import 'package:redder/core/app/resources/styles/app_theme.dart';
import 'package:redder/features/splash/presentation/screens/splash_screen.dart';
import 'package:redder/generated/locale_keys.g.dart';

import 'core/locale/supported_locales.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjection();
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
          home: SplashScreen(),
        ),
      ),
    );
  }
}