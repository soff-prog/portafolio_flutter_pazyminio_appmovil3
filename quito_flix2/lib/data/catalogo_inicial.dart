
import '../models/contenido.dart';

List<Contenido> crearCatalogo() => [
  Pelicula(
    titulo: 'Coco',
    genero: 'Animación',
    categoria: 'Populares',
    anio: 2017,
    minutos: 105,
    calificacion: 8.4,
    descripcion: 'Miguel descubre un mundo lleno de música y secretos familiares durante el Día de los Muertos.',
    imagenUrl: 'https://picsum.photos/seed/coco/300/450',
  ),
  Pelicula(
    titulo: 'Interestelar',
    genero: 'Ciencia ficción',
    categoria: 'Populares',
    anio: 2014,
    minutos: 169,
    calificacion: 8.7,
    descripcion: 'Un grupo de exploradores viaja por el espacio buscando un nuevo hogar para la humanidad.',
    imagenUrl: 'https://picsum.photos/seed/interstellar/300/450',
  ),
  Serie(
    titulo: 'Dark',
    genero: 'Misterio',
    categoria: 'Populares',
    anio: 2017,
    temporadas: 3,
    calificacion: 8.7,
    descripcion: 'La desaparición de varios niños revela secretos de una pequeña ciudad alemana.',
    imagenUrl: 'https://picsum.photos/seed/darkserie/300/450',
  ),
  Pelicula(
    titulo: 'Up',
    genero: 'Animación',
    categoria: 'Nuevas',
    anio: 2009,
    minutos: 96,
    calificacion: 8.3,
    descripcion: 'Un anciano emprende una aventura extraordinaria acompañado de un joven explorador.',
    imagenUrl: 'https://picsum.photos/seed/upmovie/300/450',
  ),
  Serie(
    titulo: 'La casa de papel',
    genero: 'Acción',
    categoria: 'Populares',
    anio: 2017,
    temporadas: 5,
    calificacion: 8.2,
    descripcion: 'Un grupo de personas participa en un elaborado plan dirigido por El Profesor.',
    imagenUrl: 'https://picsum.photos/seed/papel/300/450',
  ),
  Pelicula(
    titulo: 'Volcanes del Ecuador',
    genero: 'Documental',
    categoria: 'Nuevas',
    anio: 2026,
    minutos: 100,
    calificacion: 9.0,
    descripcion: 'Un recorrido por los paisajes y volcanes más representativos del Ecuador.',
    imagenUrl: 'https://picsum.photos/seed/volcanes/300/450',
  ),
];

const Map<String, int> reproduccionesIniciales = {
  'Coco': 1200,
  'Interestelar': 950,
  'Dark': 780,
  'Up': 640,
  'La casa de papel': 1500,
  'Volcanes del Ecuador': 300,
};
