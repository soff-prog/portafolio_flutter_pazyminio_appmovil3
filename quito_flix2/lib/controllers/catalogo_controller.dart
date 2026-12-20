
import 'package:flutter/foundation.dart';
import '../data/catalogo_inicial.dart';
import '../models/contenido.dart';
import '../services/catalogo_services.dart';

enum EstadoCarga { cargando, listo, error }

class CatalogoController extends ChangeNotifier {
  CatalogoController({CatalogoService? servicio})
      : _servicio = servicio ?? catalogoService;

  final CatalogoService _servicio;

  EstadoCarga _estado = EstadoCarga.cargando;
  String _mensajeError = '';
  List<Contenido> _catalogo = [];

  final Map<String, int> _reproducciones =
      Map.of(reproduccionesIniciales);

  final Set<String> _favoritos = {};

  String? _categoria;
  String? _genero;
  bool _desechado = false;

  EstadoCarga get estado => _estado;
  String get mensajeError => _mensajeError;
  String? get categoria => _categoria;
  String? get genero => _genero;
  int get totalFavoritos => _favoritos.length;

  Set<String> get categorias =>
      _catalogo.map((c) => c.categoria).toSet();

  Set<String> get generos =>
      _catalogo.map((c) => c.genero).toSet();

  List<Contenido> get visibles {
    return _catalogo.where((c) {
      final coincideCategoria =
          _categoria == null || c.categoria == _categoria;
      final coincideGenero =
          _genero == null || c.genero == _genero;

      return coincideCategoria && coincideGenero;
    }).toList();
  }

  bool esFavorito(Contenido c) =>
      _favoritos.contains(c.titulo);

  int reproduccionesDe(Contenido c) =>
      _reproducciones[c.titulo] ?? 0;

  Future<void> cargar() async {
    _estado = EstadoCarga.cargando;
    _notificar();

    try {
      _catalogo = await _servicio
          .obtenerCatalogo()
          .timeout(const Duration(seconds: 5));

      _estado = EstadoCarga.listo;
      _mensajeError = '';
    } catch (e) {
      _mensajeError = e.toString().replaceFirst('Exception: ', '');
      _estado = EstadoCarga.error;
    }

    _notificar();
  }

  void filtrarCategoria(String? categoria) {
    _categoria = categoria;
    _notificar();
  }

  void filtrarGenero(String? genero) {
    _genero = genero;
    _notificar();
  }

  void alternarFavorito(Contenido c) {
    if (!_favoritos.add(c.titulo)) {
      _favoritos.remove(c.titulo);
    }
    _notificar();
  }

  void reproducir(Contenido c) {
    _reproducciones[c.titulo] =
        reproduccionesDe(c) + 1;
    _notificar();
  }

  void agregar(Contenido c) {
    _catalogo.add(c);
    _reproducciones[c.titulo] = 0;
    _notificar();
  }

  void _notificar() {
    if (!_desechado) notifyListeners();
  }

  @override
  void dispose() {
    _desechado = true;
    super.dispose();
  }
}
