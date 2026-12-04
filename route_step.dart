enum RouteStepType { start, walk, stairs, elevator, arrive }

abstract class RouteStep {
  final int order;
  final String instruction;
  final RouteStepType type;

  const RouteStep({
    required this.order,
    required this.instruction,
    required this.type,
  });
}

class StartStep extends RouteStep {
  const StartStep({required int order, required String instruction})
      : super(order: order, instruction: instruction, type: RouteStepType.start);
}

class WalkStep extends RouteStep {
  final double distanceMeters;
  const WalkStep({
    required int order,
    required String instruction,
    required this.distanceMeters,
  }) : super(order: order, instruction: instruction, type: RouteStepType.walk);
}

class StairsStep extends RouteStep {
  final int fromFloor;
  final int toFloor;
  const StairsStep({
    required int order,
    required String instruction,
    required this.fromFloor,
    required this.toFloor,
  }) : super(order: order, instruction: instruction, type: RouteStepType.stairs);
}

class ElevatorStep extends RouteStep {
  final int fromFloor;
  final int toFloor;
  const ElevatorStep({
    required int order,
    required String instruction,
    required this.fromFloor,
    required this.toFloor,
  }) : super(order: order, instruction: instruction, type: RouteStepType.elevator);
}

class ArriveStep extends RouteStep {
  const ArriveStep({required int order, required String instruction})
      : super(order: order, instruction: instruction, type: RouteStepType.arrive);
}
