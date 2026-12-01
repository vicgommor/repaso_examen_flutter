import 'package:flutter/material.dart';
import '../../domain/entities/pelicula.dart';
class PeliculaCard extends StatelessWidget {
  const PeliculaCard({super.key, required this.pelicula});
  final Pelicula pelicula;
  @override
  Widget build(BuildContext context) {
    return Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
      const Icon(Icons.movie, size: 40),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(pelicula.titulo, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(pelicula.genero),
        Text('${pelicula.anio} · ${pelicula.duracion} minutos'),
      ])),
    ])));
  }
}
