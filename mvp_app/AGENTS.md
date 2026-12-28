# Reglas del proyecto — MVP Módulo Universitario
- Framework: Flutter 3.50+ (Dart 3.x), objetivo web (`flutter run -d web-server`).
- Estado (R5): ChangeNotifier (base G1-G2; adaptar a provider/Riverpod/Cubit según grupo).
- Arquitectura (R4): domain/repositories (abstract interface class), data/repositories (JSON local), presentation/state (clase sealed de 4 estados), presentation/pages (lista, detalle, formulario).
- Idioma: identificadores y comentarios en español; sin auth, BD real ni backend.
- Calidad: cero errores y cero advertencias en `flutter analyze`; pruebas unitarias y de widget en `flutter test`.
