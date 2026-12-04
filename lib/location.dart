enum LocationAvailability { available, occupied, closed, maintenance }

class Location {
  final String id;
  final String name;
  final String block;
  final int floor;
  final LocationAvailability availability;

  const Location({
    required this.id,
    required this.name,
    required this.block,
    required this.floor,
    required this.availability,
  });
}
