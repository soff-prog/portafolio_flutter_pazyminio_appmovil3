
import 'package:flutter/material.dart';

final ValueNotifier<ThemeMode> modoTema =
    ValueNotifier(ThemeMode.dark);

class AppTheme {
  static const Color marca = Color(0xFF14213D);
  static const Color dorado = Color(0xFFC9982B);

  static ThemeData get claro => _crear(Brightness.light);
  static ThemeData get oscuro => _crear(Brightness.dark);

  static ThemeData _crear(Brightness brillo) {
    final colores = ColorScheme.fromSeed(
      seedColor: marca,
      secondary: dorado,
      brightness: brillo,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colores,
      scaffoldBackgroundColor: brillo == Brightness.dark
          ? const Color(0xFF10131C)
          : const Color(0xFFF5F5F5),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: colores.primaryContainer,
        foregroundColor: colores.onPrimaryContainer,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
