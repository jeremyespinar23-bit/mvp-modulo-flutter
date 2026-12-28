import 'package:flutter/material.dart';
import '../state/avisos_controller.dart';
import '../state/estado_carga.dart';
import 'crear_aviso_page.dart';
import 'detalle_aviso_page.dart';

class ListaAvisosPage extends StatelessWidget {
  final AvisosController controller;
  const ListaAvisosPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final estado = controller.estado;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Noticias y avisos'),
            actions: [
              IconButton(
                tooltip: 'Simular error',
                icon: const Icon(Icons.error_outline),
                onPressed: () => controller.simularError('Fallo simulado de red'),
              ),
              IconButton(
                tooltip: 'Recargar',
                icon: const Icon(Icons.refresh),
                onPressed: controller.cargar,
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CrearAvisoPage(controller: controller),
              ),
            ),
            child: const Icon(Icons.add),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Buscar por titulo o categoria...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: controller.buscar,
                ),
              ),
              Expanded(
                child: switch (estado) {
                  Cargando<Aviso>() => const Center(child: CircularProgressIndicator()),
                  ErrorCarga<Aviso>(:final mensaje) => Center(child: Text(mensaje)),
                  Vacio<Aviso>() => const Center(child: Text('Sin resultados')),
                  ConDatos<Aviso>(:final items) => ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final item = items[i];
                        return ListTile(
                          title: Text(item.titulo),
                          subtitle: Text('${item.categoria} · ${item.fecha}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetalleAvisoPage(aviso: item),
                            ),
                          ),
                        );
                      },
                    ),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
