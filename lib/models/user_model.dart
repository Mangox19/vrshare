class UserModel {
  final String uid;
  final String name;
  final String role;

  UserModel({required this.uid, required this.name, required this.role});

  Map<String, dynamic> toJson() => {
    "uid": uid,
    "name": name,
    "role": role,
  };
}
