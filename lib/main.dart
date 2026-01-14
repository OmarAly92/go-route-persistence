import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/router/app_router.dart';
import 'core/router/route_persistence_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final persistenceService = RoutePersistenceService(prefs);
  final router = AppRouter.createRouter(persistenceService);

  runApp(MyApp(router: router));
}

class MyApp extends StatelessWidget {
  final router;

  const MyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(title: 'Flutter Demo', routerConfig: router);
  }
}
