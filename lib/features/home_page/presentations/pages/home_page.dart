import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/core/locale/supported_locales.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_in_page.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(LocaleKeys.sign_in_to_continue).tr(),
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Text(
              "Current theme: ${context.watch<ThemeCubit>().state.themeMode == ThemeMode.light ? "Light" : "Dark"}",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                context.setLocale(SupportedLocales.ruLocal);
              });
            },
            icon: Icon(Icons.change_circle),
          ),
          const Text('You are signed in!'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              context.read<AuthBloc>().add(SignOutRequested());
              context.pushReplacement("/sign-in");
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
