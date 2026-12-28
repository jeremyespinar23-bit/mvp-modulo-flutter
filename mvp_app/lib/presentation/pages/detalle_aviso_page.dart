import 'package:flutter/material.dart';
import '../state/estado_carga.dart';

class DetalleAvisoPage extends StatelessWidget {
  final Aviso aviso;
  const DetalleAvisoPage({super.key, required this.aviso});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(aviso.id)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(aviso.titulo, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('Categoria: ${aviso.categoria} · Fecha: ${aviso.fecha}'),
            const Divider(height: 24),
            Text(aviso.resumen, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
