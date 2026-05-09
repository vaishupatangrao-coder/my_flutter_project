// lib/models/api_models.dart
import 'dart:convert';

ApiModel apiModelFromJson(String str) => ApiModel.fromJson(json.decode(str));

String apiModelToJson(ApiModel data) => json.encode(data.toJson());

class ApiModel {
  String status;
  String token;
  int expiresIn;
  User user;

  ApiModel({
    required this.status,
    required this.token,
    required this.expiresIn,
    required this.user,
  });

  factory ApiModel.fromJson(Map<String, dynamic> json) => ApiModel(
    status: json["status"] ?? "error",
    token: json["token"] ?? "",
    expiresIn: json["expires_in"] ?? 0,
    user: User.fromJson(json["user"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "token": token,
    "expires_in": expiresIn,
    "user": user.toJson(),
  };
}

class User {
  int id;
  String name;
  String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] ?? 0,
    name: json["name"] ?? "Unknown",
    email: json["email"] ?? "No Email",
  );

  Map<String, dynamic> toJson() => {"id": id, "name": name, "email": email};
}
