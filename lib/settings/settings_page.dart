import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:test_ui/bloc/theme/theme_bloc.dart';
import 'package:test_ui/widgets/Custom/custom_appbar.dart';
import 'package:test_ui/widgets/Custom/custom_primary_text.dart';
import 'package:test_ui/widgets/theme_toggle.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(username: "Settings", onSettingsTap: () {}),
      body: Column(
        children: [
          BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              final isDark = state.themeData.brightness == Brightness.dark;

              return ListTile(
                leading: const Icon(Iconsax.brush),
                title: const CustomPrimaryText(text: "Theme Mode", size: 15),
                trailing: ThemeToggle(
                  isDark: isDark,
                  onToggle: () {
                    context.read<ThemeBloc>().add(ToggleTheme());
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
