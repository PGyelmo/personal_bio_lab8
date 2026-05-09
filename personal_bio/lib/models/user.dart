import 'dart:convert';

class User {
  String name;
  int age;
  String email;
  String bio;

  User({
    required this.name,
    required this.age,
    required this.email,
    required this.bio,
  });

  Map<String, dynamic> toMap() {
    return {'name': name, 'age': age, 'email': email, 'bio': bio};
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      age: map['age'] ?? 0,
      email: map['email'] ?? '',
      bio: map['bio'] ?? '',
    );
  }

  String toJson() => jsonEncode(toMap());

  factory User.fromJson(String source) => User.fromMap(jsonDecode(source));
}
