class User {
  final String id;
  final String email;
  final String name;
  final String passwordHash;  // для простоты — строка, хешировать можно потом

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.passwordHash,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'name': name,
    'passwordHash': passwordHash,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    email: json['email'],
    name: json['name'],
    passwordHash: json['passwordHash'],
  );
}
