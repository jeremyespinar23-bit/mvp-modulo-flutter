import '../../presentation/state/estado_carga.dart';

abstract interface class AvisosRepository {
  Future<List<Aviso>> obtenerAvisos();
}
