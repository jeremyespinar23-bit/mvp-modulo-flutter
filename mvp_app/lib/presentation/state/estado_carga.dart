class Aviso {
  final String id;
  final String titulo;
  final String categoria;
  final String resumen;
  final String fecha;

  const Aviso({
    required this.id,
    required this.titulo,
    required this.categoria,
    required this.resumen,
    required this.fecha,
  });

  factory Aviso.fromJson(Map<String, dynamic> json) {
    return Aviso(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      categoria: json['categoria'] as String,
      resumen: json['resumen'] as String,
      fecha: json['fecha'] as String,
    );
  }
}

sealed class EstadoCarga<T> {
  const EstadoCarga();
}

final class Cargando<T> extends EstadoCarga<T> {
  const Cargando();
}

final class ConDatos<T> extends EstadoCarga<T> {
  final List<T> items;
  const ConDatos(this.items);
}

final class Vacio<T> extends EstadoCarga<T> {
  const Vacio();
}

final class ErrorCarga<T> extends EstadoCarga<T> {
  final String mensaje;
  const ErrorCarga(this.mensaje);
}
