import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/repositories/avisos_repository.dart';
import '../../presentation/state/estado_carga.dart';

class JsonAvisosRepository implements AvisosRepository {
  final String assetPath;
  const JsonAvisosRepository({this.assetPath = 'assets/data/items.json'});

  @override
  Future<List<Aviso>> obtenerAvisos() async {
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Aviso.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
