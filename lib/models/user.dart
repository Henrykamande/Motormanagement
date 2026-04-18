class User {
  final int id;
  final String name;
  final String email;
  final String role;

  User(
      {required this.id,
      required this.name,
      required this.email,
      required this.role});

  // Convert a User object to a Map
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        "role": role,
      };

  // Create a User object from a Map
  factory User.fromJson(Map<String, dynamic> json) => User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role']);
}
