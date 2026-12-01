import '../../domain/entities/pelicula.dart';
import '../services/peliculas_ejemplo.dart';
class PeliculasRepository {
  final api = PeliculasEjemplo();
  late final List<Pelicula> _peliculas = api.getPeliculas().map((json) => Pelicula.fromJSON(json)).toList();
  List<String> getGeneros() => api.getGeneros();
  List<Pelicula> getPeliculas() => _peliculas;
  List<Pelicula> getPeliculasPorGenero(String genero) => _peliculas.where((p) => p.genero == genero).toList();
}
