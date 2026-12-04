import 'location.dart';

class LocationModel extends Location {
  const LocationModel({
    required String id,
    required String name,
    required String block,
    required int floor,
    required LocationAvailability availability,
  }) : super(
          id: id,
          name: name,
          block: block,
          floor: floor,
          availability: availability,
        );

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      block: json['block'] as String,
      floor: (json['floor'] as num).toInt(),
      availability: _parseStatus(json['status'] as String?),
    );
  }

  static LocationAvailability _parseStatus(String? raw) {
    return LocationAvailability.values.firstWhere(
      (s) => s.name == raw,
      orElse: () => LocationAvailability.closed,
    );
  }
}
