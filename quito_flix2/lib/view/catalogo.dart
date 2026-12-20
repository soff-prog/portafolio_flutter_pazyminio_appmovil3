
import 'package:flutter/material.dart';
import '../controllers/catalogo_controller.dart';
import '../models/contenido.dart';
import '../theme/app_theme.dart';
import '../widgets/contenido_card.dart';
import '../routers/rutas.dart';
import 'formulario_view.dart';
import 'reproductor_view.dart';

class CatalogoView extends StatefulWidget {
  const CatalogoView({super.key});

  @override
  State<CatalogoView> createState() => _CatalogoViewState();
}

class _CatalogoViewState extends State<CatalogoView> {
  final _controller = CatalogoController();

  @override
  void initState() {
    super.initState();
    _controller.cargar();
  }

  void _abrirReproductor(Contenido contenido) {
    _controller.reproducir(contenido);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReproductorView(contenido: contenido),
      ),
    );
  }

  Future<void> _agregarContenido() async {
    final nuevo = await Navigator.push<Contenido>(
      context,
      MaterialPageRoute(
        builder: (_) => const FormularioView(),
      ),
    );

    if (nuevo == null || !mounted) return;

    _controller.agregar(nuevo);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${nuevo.titulo} agregado correctamente'),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final c = _controller;

        return Scaffold(
          appBar: AppBar(
            title: const Text('QuitoFlix'),
            actions: [
              IconButton(
                tooltip: 'Cambiar tema',
                onPressed: () {
                  modoTema.value =
                      modoTema.value == ThemeMode.dark
                          ? ThemeMode.light
                          : ThemeMode.dark;
                },
                icon: Icon(
                  modoTema.value == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
              ),
              IconButton(
                tooltip: 'Acerca de',
                onPressed: () {
                  Navigator.pushNamed(context, Ruta.acerca);
                },
                icon: const Icon(Icons.info_outline),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.red),
                    const SizedBox(width: 4),
                    Text('${c.totalFavoritos}'),
                  ],
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _agregarContenido,
            icon: const Icon(Icons.add),
            label: const Text('Agregar'),
          ),
          body: _construirContenido(c),
        );
      },
    );
  }

  Widget _construirContenido(CatalogoController c) {
    if (c.estado == EstadoCarga.cargando) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (c.estado == EstadoCarga.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 65),
            const SizedBox(height: 12),
            Text(c.mensajeError),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: c.cargar,
              child: const Text('Intentar nuevamente'),
            ),
          ],
        ),
      );
    }

    final lista = c.visibles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Descubre tu entretenimiento favorito',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              ChoiceChip(
                label: const Text('Todas'),
                selected: c.categoria == null,
                onSelected: (_) => c.filtrarCategoria(null),
              ),
              const SizedBox(width: 8),
              for (final categoria in c.categorias)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(categoria),
                    selected: c.categoria == categoria,
                    onSelected: (_) =>
                        c.filtrarCategoria(categoria),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              ChoiceChip(
                label: const Text('Todos los géneros'),
                selected: c.genero == null,
                onSelected: (_) => c.filtrarGenero(null),
              ),
              const SizedBox(width: 8),
              for (final genero in c.generos)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(genero),
                    selected: c.genero == genero,
                    onSelected: (_) => c.filtrarGenero(genero),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: lista.isEmpty
              ? const Center(
                  child: Text('No hay películas disponibles'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 90),
                  itemCount: lista.length,
                  itemBuilder: (context, index) {
                    final contenido = lista[index];

                    return ContenidoCard(
                      contenido: contenido,
                      favorito: c.esFavorito(contenido),
                      reproducciones:
                          c.reproduccionesDe(contenido),
                      alReproducir: () =>
                          _abrirReproductor(contenido),
                      alFavorito: () =>
                          c.alternarFavorito(contenido),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
