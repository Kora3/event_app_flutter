class RegistrationModel {
  final String id;
  final String eventId;
  final String firstName;
  final String lastName;
  final String email;
  final DateTime registeredAt;

  RegistrationModel({
    required this.id,
    required this.eventId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.registeredAt,
  });

  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      id: json['id'] ?? '',
      eventId: json['eventId'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      registeredAt: DateTime.parse(json['registeredAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'eventId': eventId,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'registeredAt': registeredAt.toIso8601String(),
    };
  }
}
