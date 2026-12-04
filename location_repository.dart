import 'location.dart';
import 'route_step.dart';

abstract class LocationRepository {
  Future<List<Location>> getLocations({String? query});
  Future<Location?> getLocationById(String id);
  Future<List<RouteStep>> getRoute({
    required String fromLocationId,
    required String toLocationId,
  });
}
