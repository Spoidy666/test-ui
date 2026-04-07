import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_ui/Theme/theme.dart';

abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

class ToggleTheme extends ThemeEvent {}

class ThemeState extends Equatable {
  final bool isDark;

  const ThemeState({required this.isDark});
  ThemeData get themeData {
    return isDark ? darkmode : lightmode;
  }

  @override
  List<Object?> get props => [isDark];
}

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const _themeKey = 'isDarkMode';

  ThemeBloc() : super(const ThemeState(isDark: false)) {
    on<ToggleTheme>(_onToggleTheme);
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;

    emit(ThemeState(isDark: isDark));
  }

  Future<void> _onToggleTheme(
    ToggleTheme event,
    Emitter<ThemeState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final newIsDark = !state.isDark;

    emit(ThemeState(isDark: newIsDark));
    await prefs.setBool(_themeKey, newIsDark);
  }
}
