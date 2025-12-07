// models/user.dart

// Logged-in user object
class MyUser {
  final String id;
  final String fullName;

  MyUser({required this.id, required this.fullName});
}

// Registration user data
class UserData {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String role;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.role,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'phone': phone,
    'address': address,
    'role': role,
  };
}
