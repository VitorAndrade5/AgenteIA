import 'dart:convert';
import 'location.dart';
import 'route_step.dart';
import 'location_repository.dart';
import 'route_step_factory.dart';
import 'location_model.dart';

class MockLocationRepository implements LocationRepository {
  static const String _locationsJson = '''
  {
    "data": [
      {"id": "r-101", "name": "Sala 101", "block": "A", "floor": 1, "status": "available"},
      {"id": "r-204", "name": "Laboratório 204", "block": "B", "floor": 2, "status": "occupied"},
      {"id": "aud-1", "name": "Auditório Central", "block": "A", "floor": 0, "status": "available"},
      {"id": "lib-1", "name": "Biblioteca", "block": "C", "floor": 1, "status": "closed"},
      {"id": "r-305", "name": "Sala 305", "block": "D", "floor": 3, "status": "maintenance"}
    ]
  }
  ''';

  static const String _routeJson = '''
  {
    "from": "aud-1",
    "to": "r-204",
    "total_distance_m": 85.0,
    "steps": [
      {"type": "start", "instruction": "Você está no Auditório Central (Bloco A)"},
      {"type": "walk", "instruction": "Siga pelo corredor principal até o Bloco B", "distance_m": 60.0},
      {"type": "elevator", "instruction": "Pegue o elevador até o 2º andar", "from_floor": 0, "to_floor": 2},
      {"type": "walk", "instruction": "Vire à direita e siga até o fim do corredor", "distance_m": 25.0},
      {"type": "arrive", "instruction": "Você chegou ao Laboratório 204"}
    ]
  }
  ''';

  Future<void> _fakeLatency() => Future<void>.delayed(const Duration(milliseconds: 400));

  @override
  Future<List<Location>> getLocations({String? query}) async {
    await _fakeLatency();
    final decoded = jsonDecode(_locationsJson) as Map<String, dynamic>;
    
    // O segredo aqui é o .map<Location> para garantir o tipo correto da lista
    final List<Location> list = (decoded['data'] as List<dynamic>)
        .map<Location>((e) => LocationModel.fromJson(e as Map<String, dynamic>))
        .toList();

    if (query == null || query.trim().isEmpty) return list;
    final q = query.toLowerCase();
    return list.where((l) => l.name.toLowerCase().contains(q) || l.block.toLowerCase() == q).toList();
  }

  @override
  Future<Location?> getLocationById(String id) async {
    final all = await getLocations();
    for (final l in all) {
      if (l.id == id) return l;
    }
    return null;
  }

  @override
  Future<List<RouteStep>> getRoute({
    required String fromLocationId,
    required String toLocationId,
  }) async {
    await _fakeLatency();
    final decoded = jsonDecode(_routeJson) as Map<String, dynamic>;
    return RouteStepFactory.fromJsonList(decoded['steps'] as List<dynamic>);
  }
}
