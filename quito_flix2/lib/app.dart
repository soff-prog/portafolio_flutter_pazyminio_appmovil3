
import 'package:flutter/material.dart';
import 'routers/rutas.dart';
import 'theme/app_theme.dart';

class QuitoFlixApp extends StatelessWidget {
  const QuitoFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modoTema,
      builder: (context, modo, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'QuitoFlix',
          theme: AppTheme.claro,
          darkTheme: AppTheme.oscuro,
          themeMode: modo,
          initialRoute: Ruta.bienvenida,
          routes: Ruta.mapa,
        );
      },
    );
  }
}
