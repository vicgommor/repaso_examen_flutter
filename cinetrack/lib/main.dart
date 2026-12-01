import 'package:flutter/material.dart';
import 'ui/screens/launcher_screen.dart';
import 'themes/tema_cine.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CineTrack', theme: temaCine, home: const LauncherScreen(),
  );
}
