
import 'package:flutter/material.dart';
import '../view/bienvenida.dart';
import '../view/login_view.dart';
import '../view/registro_view.dart';
import '../view/catalogo.dart';
import '../view/acerca_view.dart';

class Ruta {
  static const bienvenida = '/';
  static const login = '/login';
  static const registro = '/registro';
  static const catalogo = '/catalogo';
  static const acerca = '/acerca';

  static final Map<String, WidgetBuilder> mapa = {
    bienvenida: (context) => const BienvenidaView(),
    login: (context) => const LoginView(),
    registro: (context) => const RegistroView(),
    catalogo: (context) => const CatalogoView(),
    acerca: (context) => const AcercaView(),
  };
}
