class EventModel {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final int capacity;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int registrationsCount;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.capacity,
    required this.createdAt,
    required this.updatedAt,
    this.registrationsCount = 0,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      location: json['location'] ?? '',
      capacity: json['capacity'] ?? 0,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      registrationsCount: json['registrationsCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'location': location,
      'capacity': capacity,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'registrationsCount': registrationsCount,
    };
  }

  bool get isFull => registrationsCount >= capacity;
  int get remainingPlaces => capacity - registrationsCount;
}
