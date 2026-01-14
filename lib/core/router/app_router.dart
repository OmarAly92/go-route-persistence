import 'package:go_router/go_router.dart';
import '../../feature/screen1.dart';
import '../../feature/screen2.dart';
import '../../feature/screen3.dart';
import 'route_persistence_service.dart';

class AppRouter {
  static GoRouter createRouter(RoutePersistenceService persistenceService) {
    final router = GoRouter(
      initialLocation: persistenceService.getLastRoute(),
      routes: [
        GoRoute(path: '/screen1', builder: (context, state) => const Screen1()),
        GoRoute(path: '/screen2', builder: (context, state) => const Screen2()),
        GoRoute(path: '/screen3', builder: (context, state) => const Screen3()),
      ],
    );

    router.routerDelegate.addListener(() {
      final currentRoute = router.routerDelegate.currentConfiguration.uri.toString();
      persistenceService.saveRoute(currentRoute);
    });

    return router;
  }
}
