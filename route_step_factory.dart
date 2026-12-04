import 'route_step.dart';

/// Fábrica que converte o JSON da API em objetos de rota.
class RouteStepFactory {
  RouteStepFactory._();

  static List<RouteStep> fromJsonList(List<dynamic> jsonList) {
    return [
      for (var i = 0; i < jsonList.length; i++)
        fromJson(jsonList[i] as Map<String, dynamic>, order: i + 1),
    ];
  }

  static RouteStep fromJson(Map<String, dynamic> json, {required int order}) {
    final type = json['type'] as String?;
    final instruction = (json['instruction'] as String?) ?? '';

    switch (type) {
      case 'start':
        return StartStep(order: order, instruction: instruction);
      case 'walk':
        return WalkStep(
          order: order,
          instruction: instruction,
          distanceMeters: (json['distance_m'] as num?)?.toDouble() ?? 0,
        );
      case 'stairs':
        return StairsStep(
          order: order,
          instruction: instruction,
          fromFloor: (json['from_floor'] as num).toInt(),
          toFloor: (json['to_floor'] as num).toInt(),
        );
      case 'elevator':
        return ElevatorStep(
          order: order,
          instruction: instruction,
          fromFloor: (json['from_floor'] as num).toInt(),
          toFloor: (json['to_floor'] as num).toInt(),
        );
      case 'arrive':
        return ArriveStep(order: order, instruction: instruction);
      default:
        throw FormatException('Tipo de passo desconhecido: "$type"');
    }
  }
}
