import 'package:flutter/material.dart';
import 'peliculas_screen.dart';
class LauncherScreen extends StatelessWidget {
  const LauncherScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('CineTrack')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.movie_creation_outlined, size: 90),
      const SizedBox(height: 16),
      Text('Tu rincón de cine', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 24),
      ElevatedButton(onPressed: () {
        Navigator.push<void>(context, MaterialPageRoute<void>(builder: (_) => PeliculasScreen()));
      }, child: const Text('Ver catálogo')),
    ])),
  );
}
