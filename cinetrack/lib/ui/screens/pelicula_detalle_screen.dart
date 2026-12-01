import 'package:flutter/material.dart';
import '../../domain/entities/pelicula.dart';

class PeliculaDetalleScreen extends StatefulWidget {
  const PeliculaDetalleScreen({super.key, required this.pelicula});
  final Pelicula pelicula;
  @override
  State<PeliculaDetalleScreen> createState() => _PeliculaDetalleScreenState();
}
class _PeliculaDetalleScreenState extends State<PeliculaDetalleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de la pelicula'), actions: [
        IconButton(
          icon: Icon(widget.pelicula.favorita ? Icons.favorite : Icons.favorite_border),
          onPressed: () { setState(() { widget.pelicula.favorita = !widget.pelicula.favorita; }); },
        ),
      ]),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        const Icon(Icons.movie, size: 80),
        Text(widget.pelicula.titulo, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(widget.pelicula.genero),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('${widget.pelicula.anio}'),
          const SizedBox(width: 16),
          Text('${widget.pelicula.duracion} minutos'),
        ]),
        const Divider(),
        const Text('Descripción', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(widget.pelicula.descripcion),
        Text(widget.pelicula.favorita ? 'Favorita' : 'No favorita'),
        Text(widget.pelicula.vista ? 'Vista' : 'No vista'),
        ElevatedButton.icon(
          label: Text(widget.pelicula.vista ? 'Desmarcar' : 'Marcar como vista'),
          icon: Icon(widget.pelicula.vista ? Icons.visibility_off : Icons.visibility),
          onPressed: () { _mostrarConfirmacion(); },
        ),
      ])),
    );
  }
  Future<void> _mostrarConfirmacion() async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(widget.pelicula.vista ? 'Desmarcar' : 'Marcar como vista'),
          content: Text(widget.pelicula.vista ? '¿Está seguro de querer desmarcar esta película como vista?' : '¿Está seguro de querer marcar esta película como vista?'),
          actions: [
            TextButton(child: const Text('Sí'), onPressed: () {
              setState(() { widget.pelicula.vista = !widget.pelicula.vista; });
              Navigator.of(context).pop();
            }),
            TextButton(child: const Text('No'), onPressed: () { Navigator.of(context).pop(); }),
          ],
        );
      },
    );
  }
}
