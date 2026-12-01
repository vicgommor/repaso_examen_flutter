import 'package:cinetrack/ui/screens/pelicula_form_screen.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/peliculas_repository.dart';
import '../../domain/entities/pelicula.dart';
import '../widgets/pelicula_card.dart';
import 'pelicula_detalle_screen.dart';

class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});
  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {
  final _repository = PeliculasRepository();
  String _generoSeleccionado = 'Todas';
  String _peliBuscada = '';
  final List<String> _generos = [
    'Todas',
    'Ciencia ficción',
    'Drama',
    'Animación',
    'Terror'
  ];

  List<Pelicula> _filtrarPeliculas() {
    List<Pelicula> peliculas = _repository.getPeliculas();
    if (_generoSeleccionado != 'Todas') {
      peliculas =
          peliculas.where((p) => p.genero == _generoSeleccionado).toList();
    }
    peliculas = peliculas
        .where(
            (p) => p.titulo.toLowerCase().contains(_peliBuscada.toLowerCase()))
        .toList();
    return peliculas;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PeliculaFormScreen(),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
        appBar: AppBar(title: const Text('Catálogo')),
        body: Column(children: [
          _barraBusqueda(),
          _creaFiltroGeneros(),
          Expanded(child: _creaListaPeliculas(_filtrarPeliculas())),
        ]),
      );
  Widget _creaListaPeliculas(List<Pelicula> peliculas) {
    return ListView.builder(
      itemCount: peliculas.length,
      itemBuilder: (context, index) {
        return InkWell(
          child: PeliculaCard(pelicula: peliculas[index]),
          onTap: () async {
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        PeliculaDetalleScreen(pelicula: peliculas[index])));
            if (mounted) setState(() {});
          },
        );
      },
    );
  }

  Widget _creaFiltroGeneros() {
    return DropdownButton<String>(
      value: _generoSeleccionado,
      items: _generos
          .map((genero) =>
              DropdownMenuItem<String>(value: genero, child: Text(genero)))
          .toList(),
      onChanged: (valor) {
        if (valor != null)
          setState(() {
            _generoSeleccionado = valor;
          });
      },
    );
  }

  Widget _barraBusqueda() {
    return TextField(
      decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search), hintText: 'Buscar pelicula...'),
      onChanged: (value) {
        setState(() {
          _peliBuscada = value;
        });
      },
    );
  }
}
