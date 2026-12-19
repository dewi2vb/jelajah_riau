import 'package:flutter/material.dart';

class Warna {
  static const primary = Color(0xFF256FE3);
  static const navy = Color(0xFF173661);
  static const gold = Color(0xFFFFC857);
  static const coral = Color(0xFFB64D32);
  static const background = Color(0xFFF6F8FC);
  static const ink = Color(0xFF172033);
  static const muted = Color(0xFF626F82);
  static const border = Color(0xFFE4EAF2);

  static const laut = primary;
  static const lautTua = navy;
  static const songket = gold;
  static const marun = coral;
  static const latar = background;

  static const gradasi = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, primary],
  );
}

final temaAplikasi = () {
  final skema = ColorScheme.fromSeed(seedColor: Warna.primary).copyWith(
    primary: Warna.primary,
    secondary: Warna.gold,
    tertiary: Warna.coral,
    surface: Colors.white,
    onSurface: Warna.ink,
  );
  final bulat = RoundedRectangleBorder(borderRadius: BorderRadius.circular(20));
  return ThemeData(
    useMaterial3: true,
    colorScheme: skema,
    fontFamily: 'PlusJakartaSans',
    scaffoldBackgroundColor: Warna.background,
    textTheme: ThemeData.light().textTheme.apply(
      bodyColor: Warna.ink,
      displayColor: Warna.ink,
      fontFamily: 'PlusJakartaSans',
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Warna.background,
      foregroundColor: Warna.navy,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shadowColor: const Color(0x14173361),
      surfaceTintColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      shape: bulat,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF5F7FB),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      hintStyle: const TextStyle(color: Warna.muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFD14343)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFD14343), width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: bulat,
        backgroundColor: Warna.primary,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: bulat,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shadowColor: const Color(0x14173361),
      elevation: 2,
      height: 72,
      indicatorColor: Color(0xFFEEF4FF),
      indicatorShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? Warna.primary : Warna.muted,
          size: selected ? 24 : 22,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          color: selected ? Warna.navy : Warna.muted,
          fontSize: 11,
          fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
        );
      }),
    ),
  );
}();
