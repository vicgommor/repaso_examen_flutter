import 'package:flutter/material.dart';

class PeliculaFormScreen extends StatefulWidget {
  const PeliculaFormScreen({super.key});

  @override
  State<PeliculaFormScreen> createState() => _PeliculaFormScreenState();
}

class _PeliculaFormScreenState extends State<PeliculaFormScreen> {

  final _tituloController = TextEditingController();
  final _generoController = TextEditingController();
  final _anioController = TextEditingController();
  final _duracionController = TextEditingController();
  final _descripcionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nueva pelicula'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  controller: _tituloController,
                  decoration: InputDecoration(
                    labelText: 'titulo',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _generoController,
                  decoration: InputDecoration(
                    labelText: 'genero',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _anioController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'año',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _duracionController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'duracion',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descripcionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'descripcion',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    
                  },
                  child: const Text('Enviar'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
  _tituloController.dispose(),
  _generoController.dispose(),
  _anioController.dispose(),
  _duracionController.dispose(),
  _descripcionController.dispose(),
  super.dispose();
}
}
