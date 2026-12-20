
abstract class Contenido {
  final String titulo;
  final String genero;
  final String categoria;
  final int anio;
  final String descripcion;
  final String imagenUrl;
  double _calificacion;

  Contenido({
    required this.titulo,
    required this.genero,
    required this.categoria,
    required this.anio,
    required this.descripcion,
    required this.imagenUrl,
    double calificacion = 0,
  }) : _calificacion = calificacion.clamp(0, 10).toDouble();

  double get calificacion => _calificacion;

  set calificacion(double valor) {
    if (valor >= 0 && valor <= 10) {
      _calificacion = valor;
    }
  }

  String get tipo;
  String detalle();

  @override
  String toString() =>
      '$tipo: $titulo ($anio) ★ ${_calificacion.toStringAsFixed(1)}';
}

class Pelicula extends Contenido {
  final int minutos;

  Pelicula({
    required super.titulo,
    required super.genero,
    required super.categoria,
    required super.anio,
    required super.descripcion,
    required super.imagenUrl,
    super.calificacion = 0,
    this.minutos = 90,
  });

  @override
  String get tipo => 'Película';

  @override
  String detalle() => '$genero · $anio · $minutos min';
}

class Serie extends Contenido {
  final int temporadas;

  Serie({
    required super.titulo,
    required super.genero,
    required super.categoria,
    required super.anio,
    required super.descripcion,
    required super.imagenUrl,
    super.calificacion = 0,
    this.temporadas = 1,
  });

  @override
  String get tipo => 'Serie';

  @override
  String detalle() => '$genero · $anio · $temporadas temporadas';
}
