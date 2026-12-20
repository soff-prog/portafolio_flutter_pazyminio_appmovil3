
import '../data/catalogo_inicial.dart';
import '../models/contenido.dart';

class CatalogoService {
  bool simularError = false;

  Future<List<Contenido>> obtenerCatalogo() async {
    await Future.delayed(const Duration(seconds: 2));

    if (simularError) {
      throw Exception('No se pudo conectar con QuitoFlix');
    }

    return crearCatalogo();
  }
}

final catalogoService = CatalogoService();
