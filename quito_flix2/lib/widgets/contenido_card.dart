
import 'package:flutter/material.dart';
import '../models/contenido.dart';

class ContenidoCard extends StatelessWidget {
  final Contenido contenido;
  final int reproducciones;
  final bool favorito;
  final VoidCallback alReproducir;
  final VoidCallback alFavorito;

  const ContenidoCard({
    super.key,
    required this.contenido,
    required this.reproducciones,
    required this.favorito,
    required this.alReproducir,
    required this.alFavorito,
  });

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: alReproducir,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  contenido.imagenUrl,
                  width: 105,
                  height: 145,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 105,
                    height: 145,
                    color: colores.primaryContainer,
                    child: const Icon(
                      Icons.movie,
                      size: 45,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contenido.titulo,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(contenido.detalle()),
                    const SizedBox(height: 6),
                    Text(
                      contenido.categoria,
                      style: TextStyle(
                        color: colores.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 18,
                        ),
                        Text(
                          contenido.calificacion.toStringAsFixed(1),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.visibility,
                          size: 17,
                        ),
                        const SizedBox(width: 4),
                        Text('$reproducciones'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: alReproducir,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Ver'),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: alFavorito,
                          icon: Icon(
                            favorito
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: favorito ? Colors.red : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
