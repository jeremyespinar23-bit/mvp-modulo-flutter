import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mvp_app/domain/repositories/avisos_repository.dart';
import 'package:mvp_app/presentation/pages/lista_avisos_page.dart';
import 'package:mvp_app/presentation/state/avisos_controller.dart';
import 'package:mvp_app/presentation/state/estado_carga.dart';

class FakeAvisosRepository implements AvisosRepository {
  @override
  Future<List<Aviso>> obtenerAvisos() async => const [
        Aviso(
          id: 'N-01',
          titulo: 'Examen supletorio',
          categoria: 'Academico',
          resumen: 'Publicacion de horarios en secretaria.',
          fecha: '2026-12-28',
        ),
      ];
}

void main() {
  test('Unitaria 1: valida titulo corto y acepta valido', () {
    expect(AvisosController.validarTitulo('abc'), isNotNull);
    expect(AvisosController.validarTitulo('Aviso oficial'), isNull);
  });

  test('Unitaria 2: valida resumen corto y acepta valido', () {
    expect(AvisosController.validarResumen('corto'), isNotNull);
    expect(AvisosController.validarResumen('Resumen valido de prueba.'), isNull);
  });

  test('Unitaria 3: crearAviso actualiza estado ConDatos', () async {
    final ctrl = AvisosController(FakeAvisosRepository());
    await ctrl.cargar();
    final ok = ctrl.crearAviso(
      titulo: 'Nuevo taller',
      categoria: 'Eventos',
      resumen: 'Taller practico de arquitectura Flutter.',
    );
    expect(ok, isTrue);
    expect(ctrl.estado, isA<ConDatos<Aviso>>());
    expect((ctrl.estado as ConDatos<Aviso>).items.length, 2);
  });

  testWidgets('Widget: renderiza lista y permite filtrar', (tester) async {
    final ctrl = AvisosController(FakeAvisosRepository());
    await ctrl.cargar();
    await tester.pumpWidget(MaterialApp(home: ListaAvisosPage(controller: ctrl)));
    expect(find.text('Examen supletorio'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'noexiste');
    await tester.pump();
    expect(find.text('Sin resultados'), findsOneWidget);
  });
}
