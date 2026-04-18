class Vehicle {
  int? id;
  String make;
  String model;
  int year;
  String registrationNumber;
  int capacity;
  int ownerId; // This will be set dynamically based on logged-in user

  Vehicle({
    this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.registrationNumber,
    required this.capacity,
    required this.ownerId,
  });

  // Factory method to parse JSON into Vehicle object
  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['vehicle_id'],
      make: json['make'],
      model: json['model'],
      year: json['year'],
      registrationNumber: json['registration_number'],
      capacity: json['capacity'],
      ownerId: json['owner_id'], // Assuming ownerId is provided in JSON
    );
  }

  // Method to convert Vehicle object to JSON
  Map<String, dynamic> toJson() {
    return {
      'make': make,
      'model': model,
      'year': year,
      'registration_number': registrationNumber,
      'capacity': capacity,
      'owner_id': ownerId, // This will be set dynamically
    };
  }
}
