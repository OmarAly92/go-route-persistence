import 'package:shared_preferences/shared_preferences.dart';

class RoutePersistenceService {
  static const String _lastRouteKey = 'last_route';
  static const String _defaultRoute = '/screen1';

  final SharedPreferences _prefs;

  RoutePersistenceService(this._prefs);

  Future<void> saveRoute(String route) async {
    await _prefs.setString(_lastRouteKey, route);
  }

  String getLastRoute() {
    return _prefs.getString(_lastRouteKey) ?? _defaultRoute;
  }
}
