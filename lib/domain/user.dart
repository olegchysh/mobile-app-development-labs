class User {
  const User({required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(name: json['name'] as String, email: json['email'] as String);
  }

  final String name;
  final String email;

  Map<String, dynamic> toJson() => {'name': name, 'email': email};
}
