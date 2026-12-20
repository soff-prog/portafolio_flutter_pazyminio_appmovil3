
import 'package:flutter/material.dart';
import '../models/contenido.dart';

class FormularioView extends StatefulWidget {
  const FormularioView({super.key});

  @override
  State<FormularioView> createState() => _FormularioViewState();
}

class _FormularioViewState extends State<FormularioView> {
  final _formKey = GlobalKey<FormState>();
  final _tituloCtrl = TextEditingController();
  final _anioCtrl = TextEditingController();
  final _extraCtrl = TextEditingController(text: '90');
  final _urlCtrl = TextEditingController();
  final _descripcionCtrl = TextEditingController();

  String? _genero;
  String _categoria = 'Nuevas';
  bool _esSerie = false;
  double _calificacion = 7;

  static const _generos = [
    'Acción',
    'Animación',
    'Ciencia ficción',
    'Comedia',
    'Documental',
    'Drama',
    'Misterio',
  ];

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final Contenido nuevo = _esSerie
        ? Serie(
            titulo: _tituloCtrl.text.trim(),
            genero: _genero!,
            categoria: _categoria,
            anio: int.parse(_anioCtrl.text),
            descripcion: _descripcionCtrl.text.trim(),
            imagenUrl: _urlCtrl.text.trim(),
            temporadas: int.parse(_extraCtrl.text),
            calificacion: _calificacion,
          )
        : Pelicula(
            titulo: _tituloCtrl.text.trim(),
            genero: _genero!,
            categoria: _categoria,
            anio: int.parse(_anioCtrl.text),
            descripcion: _descripcionCtrl.text.trim(),
            imagenUrl: _urlCtrl.text.trim(),
            minutos: int.parse(_extraCtrl.text),
            calificacion: _calificacion,
          );

    Navigator.pop(context, nuevo);
  }

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _anioCtrl.dispose();
    _extraCtrl.dispose();
    _urlCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final anioMax = DateTime.now().year + 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar contenido'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _tituloCtrl,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Ingrese el título'
                      : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _genero,
              decoration: const InputDecoration(
                labelText: 'Género',
                border: OutlineInputBorder(),
              ),
              items: _generos.map((g) {
                return DropdownMenuItem(
                  value: g,
                  child: Text(g),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => _genero = value);
              },
              validator: (value) =>
                  value == null ? 'Seleccione un género' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _categoria,
              decoration: const InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
              items: ['Populares', 'Nuevas', 'Recomendadas']
                  .map((c) => DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _categoria = value);
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _anioCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Año de estreno',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final anio = int.tryParse(value ?? '');

                if (anio == null ||
                    anio < 1900 ||
                    anio > anioMax) {
                  return 'Ingrese un año válido';
                }

                return null;
              },
            ),
            SwitchListTile(
              title: const Text('Es una serie'),
              value: _esSerie,
              onChanged: (value) {
                setState(() {
                  _esSerie = value;
                  _extraCtrl.text = value ? '1' : '90';
                });
              },
            ),
            TextFormField(
              controller: _extraCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: _esSerie
                    ? 'Temporadas'
                    : 'Duración en minutos',
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                final n = int.tryParse(value ?? '');
                return n == null || n <= 0
                    ? 'Ingrese un número válido'
                    : null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descripcionCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Ingrese una descripción'
                      : null,
            ),
            const SizedBox(height: 16),
            Text(
              'Calificación: ${_calificacion.toStringAsFixed(1)}',
            ),
            Slider(
              value: _calificacion,
              min: 0,
              max: 10,
              divisions: 20,
              onChanged: (value) {
                setState(() => _calificacion = value);
              },
            ),
            TextFormField(
              controller: _urlCtrl,
              decoration: const InputDecoration(
                labelText: 'URL de portada',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _guardar,
              icon: const Icon(Icons.save),
              label: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
