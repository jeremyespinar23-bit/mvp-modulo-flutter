import 'package:flutter/material.dart';
import '../state/avisos_controller.dart';

class CrearAvisoPage extends StatefulWidget {
  final AvisosController controller;
  const CrearAvisoPage({super.key, required this.controller});

  @override
  State<CrearAvisoPage> createState() => _CrearAvisoPageState();
}

class _CrearAvisoPageState extends State<CrearAvisoPage> {
  final _formKey = GlobalKey<FormState>();
  final _tituloCtrl = TextEditingController();
  final _categoriaCtrl = TextEditingController();
  final _resumenCtrl = TextEditingController();

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _categoriaCtrl.dispose();
    _resumenCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ok = widget.controller.crearAviso(
      titulo: _tituloCtrl.text,
      categoria: _categoriaCtrl.text,
      resumen: _resumenCtrl.text,
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo aviso')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tituloCtrl,
                decoration: const InputDecoration(labelText: 'Titulo'),
                validator: AvisosController.validarTitulo,
              ),
              TextFormField(
                controller: _categoriaCtrl,
                decoration: const InputDecoration(labelText: 'Categoria'),
                validator: AvisosController.validarCategoria,
              ),
              TextFormField(
                controller: _resumenCtrl,
                decoration: const InputDecoration(labelText: 'Resumen'),
                maxLines: 3,
                validator: AvisosController.validarResumen,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _guardar,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
