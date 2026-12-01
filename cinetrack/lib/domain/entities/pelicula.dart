class Pelicula {
  final int id;
  final String titulo;
  final String genero;
  final int anio;
  final int duracion;
  final String descripcion;
  bool vista;
  bool favorita;
  Pelicula({required this.id, required this.titulo, required this.genero,
    required this.anio, required this.duracion, required this.descripcion,
    this.vista = false, this.favorita = false});
  Pelicula.fromJSON(Map<String, dynamic> json) :
    id = json['id'], titulo = json['titulo'], genero = json['genero'],
    anio = json['anio'], duracion = json['duracion'], descripcion = json['descripcion'],
    vista = json['vista'] ?? false, favorita = json['favorita'] ?? false;
}
