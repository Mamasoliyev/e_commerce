import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Theme Test"),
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
      body: Center(
        child: Text(
          "Current theme: ${context.watch<ThemeCubit>().state.themeMode == ThemeMode.light ? "Light" : "Dark"}",
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
