import 'package:flutter/material.dart';
import 'data/repositories/json_avisos_repository.dart';
import 'presentation/pages/lista_avisos_page.dart';
import 'presentation/state/avisos_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const repo = JsonAvisosRepository();
  final controller = AvisosController(repo);
  await controller.cargar();
  runApp(MvpApp(controller: controller));
}

class MvpApp extends StatelessWidget {
  final AvisosController controller;
  const MvpApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVP Modulo Universitario',
      home: ListaAvisosPage(controller: controller),
    );
  }
}
