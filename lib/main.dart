import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:e_commerce/core/go_router/go_router.dart';
import 'package:e_commerce/firebase_options.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';

import 'core/bloc/theme_bloc/app_theme_cubit.dart';
import 'core/bloc/theme_bloc/app_theme_state.dart';
import 'core/bloc/bloc_scope.dart';
import 'core/di/injection_container.dart' as di;
import 'core/locale/supported_locales.dart';
import 'core/style/app_theme.dart';

/// 🔹 Background notification handler
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint("📩 Background message: ${message.notification?.title}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();

  // 🔹 Firebase background listener
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // 🔹 1️⃣ Notification ruxsatini so‘rash
  await _requestNotificationPermission();

  // 🔹 2️⃣ Location ruxsatini so‘rash
  await _requestLocationPermission();

  // 🔹 Device token olish
  final token = await FirebaseMessaging.instance.getToken();
  debugPrint("📲 Device Token: $token");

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

/// 🔹 Notification permission
Future<void> _requestNotificationPermission() async {
  final settings = await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    debugPrint("✅ Notification permission granted");
  } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
    debugPrint("❌ Notification permission denied");
  } else {
    debugPrint("⚠️ Notification permission not determined");
  }
}

/// 🔹 Location permission
Future<void> _requestLocationPermission() async {
  var status = await Permission.location.request();
  if (status.isGranted) {
    debugPrint("✅ Location permission granted");
  } else if (status.isDenied) {
    debugPrint("❌ Location permission denied");
  } else if (status.isPermanentlyDenied) {
    debugPrint("🚫 Location permission permanently denied");
    await openAppSettings();
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late final AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  @override
  void initState() {
    super.initState();
    _initDeepLinks();
    _initForegroundNotifications();
  }

  /// 🔹 Deep linklarni (App Links) tutish
  Future<void> _initDeepLinks() async {
    _appLinks = AppLinks();

    // App ish paytida kelgan link
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      debugPrint('🔗 Deep link: $uri');
      if (uri.pathSegments.isNotEmpty) {
        final path = uri.pathSegments.join('/');
        AppRouter.router.go('/$path');
      }
    });

    // App yopiq holatda ochilganda
    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      debugPrint('🚀 Initial deep link: $initialLink');
      final path = initialLink.pathSegments.join('/');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppRouter.router.go('/$path');
      });
    }
  }

  /// 🔹 Foreground va background notification listenerlar
  void _initForegroundNotifications() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("🔔 Foreground message: ${message.notification?.title}");
      if (message.notification != null && mounted) {
        final snackBar = SnackBar(
          content: Text(
            "${message.notification!.title ?? ""} - ${message.notification!.body ?? ""}",
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("📂 Notification clicked: ${message.notification?.title}");
    });
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocScope(
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) => ScreenUtilInit(
          designSize: const Size(390, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouter.router,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              locale: context.locale,
              themeMode: state.themeMode,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
            );
          },
        ),
      ),
    );
  }
}
