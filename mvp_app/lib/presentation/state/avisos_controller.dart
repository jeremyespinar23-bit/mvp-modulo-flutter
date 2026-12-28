import 'package:flutter/foundation.dart';
import '../../domain/repositories/avisos_repository.dart';
import 'estado_carga.dart';

class AvisosController extends ChangeNotifier {
  final AvisosRepository _repository;
  AvisosController(this._repository);

  List<Aviso> _todos = [];
  String _consulta = '';
  EstadoCarga<Aviso> _estado = const Cargando();

  EstadoCarga<Aviso> get estado => _estado;
  String get consulta => _consulta;

  Future<void> cargar() async {
    _estado = const Cargando();
    notifyListeners();
    try {
      _todos = await _repository.obtenerAvisos();
      _aplicarFiltro();
    } catch (e) {
      _estado = ErrorCarga('Error al cargar avisos: $e');
      notifyListeners();
    }
  }

  void simularError(String mensaje) {
    _estado = ErrorCarga(mensaje);
    notifyListeners();
  }

  void buscar(String texto) {
    _consulta = texto.trim().toLowerCase();
    _aplicarFiltro();
  }

  void _aplicarFiltro() {
    if (_todos.isEmpty) {
      _estado = const Vacio();
      notifyListeners();
      return;
    }
    final filtrados = _consulta.isEmpty
        ? _todos
        : _todos.where((a) {
            return a.titulo.toLowerCase().contains(_consulta) ||
                a.categoria.toLowerCase().contains(_consulta);
          }).toList();

    _estado = filtrados.isEmpty ? const Vacio() : ConDatos(filtrados);
    notifyListeners();
  }

  static String? validarTitulo(String? valor) {
    final v = (valor ?? '').trim();
    if (v.length < 4) return 'Minimo 4 caracteres.';
    return null;
  }

  static String? validarCategoria(String? valor) {
    final v = (valor ?? '').trim();
    if (v.isEmpty) return 'Categoria obligatoria.';
    return null;
  }

  static String? validarResumen(String? valor) {
    final v = (valor ?? '').trim();
    if (v.length < 10) return 'Minimo 10 caracteres.';
    return null;
  }

  bool crearAviso({
    required String titulo,
    required String categoria,
    required String resumen,
    String fecha = '2026-12-28',
  }) {
    if (validarTitulo(titulo) != null ||
        validarCategoria(categoria) != null ||
        validarResumen(resumen) != null) {
      return false;
    }
    final nuevo = Aviso(
      id: 'N-${_todos.length + 1}',
      titulo: titulo.trim(),
      categoria: categoria.trim(),
      resumen: resumen.trim(),
      fecha: fecha,
    );
    _todos = [nuevo, ..._todos];
    _aplicarFiltro();
    return true;
  }
}
