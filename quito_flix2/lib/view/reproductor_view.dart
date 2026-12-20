
import 'package:flutter/material.dart';
import '../models/contenido.dart';

class ReproductorView extends StatefulWidget {
  final Contenido contenido;

  const ReproductorView({
    super.key,
    required this.contenido,
  });

  @override
  State<ReproductorView> createState() => _ReproductorViewState();
}

class _ReproductorViewState extends State<ReproductorView> {
  bool _reproduciendo = false;
  bool _subtitulos = false;
  double _volumen = 0.7;
  double _progreso = 0;
  String _calidad = 'HD';

  @override
  Widget build(BuildContext context) {
    final contenido = widget.contenido;

    return Scaffold(
      appBar: AppBar(
        title: Text(contenido.titulo),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    contenido.imagenUrl,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.black,
                      child: const Icon(
                        Icons.movie,
                        size: 100,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 300,
                    color: Colors.black45,
                  ),
                  Icon(
                    _reproduciendo
                        ? Icons.play_circle
                        : Icons.movie_creation,
                    color: Colors.white,
                    size: 85,
                  ),
                  Positioned(
                    bottom: 15,
                    child: Text(
                      _reproduciendo
                          ? 'Reproduciendo'
                          : 'Vista previa de ${contenido.titulo}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              contenido.titulo,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(contenido.detalle()),
            const SizedBox(height: 12),
            Text(
              contenido.descripcion,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 25),
            const Text(
              'Reproducción',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: _progreso,
              min: 0,
              max: 100,
              onChanged: (value) {
                setState(() => _progreso = value);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _progreso =
                          (_progreso - 10).clamp(0, 100).toDouble();
                    });
                  },
                  icon: const Icon(Icons.replay_10),
                  iconSize: 32,
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _reproduciendo = !_reproduciendo;
                    });
                  },
                  icon: Icon(
                    _reproduciendo
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                  ),
                  iconSize: 55,
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _progreso =
                          (_progreso + 10).clamp(0, 100).toDouble();
                    });
                  },
                  icon: const Icon(Icons.forward_10),
                  iconSize: 32,
                ),
              ],
            ),
            const Divider(height: 35),
            Row(
              children: [
                const Icon(Icons.volume_up),
                const SizedBox(width: 12),
                Expanded(
                  child: Slider(
                    value: _volumen,
                    min: 0,
                    max: 1,
                    onChanged: (value) {
                      setState(() => _volumen = value);
                    },
                  ),
                ),
                Text('${(_volumen * 100).round()}%'),
              ],
            ),
            SwitchListTile(
              title: const Text('Subtítulos'),
              subtitle: const Text('Activar o desactivar subtítulos'),
              value: _subtitulos,
              onChanged: (value) {
                setState(() => _subtitulos = value);
              },
              secondary: const Icon(Icons.subtitles),
            ),
            ListTile(
              leading: const Icon(Icons.high_quality),
              title: const Text('Calidad de reproducción'),
              trailing: DropdownButton<String>(
                value: _calidad,
                items: ['SD', 'HD', '4K'].map((calidad) {
                  return DropdownMenuItem(
                    value: calidad,
                    child: Text(calidad),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _calidad = value);
                  }
                },
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Volver al catálogo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
