import 'package:flutter_dotenv/flutter_dotenv.dart';

class UserModel {
  final String firstName = dotenv.env['FIRST_NAME'] ?? '';
  final String lastName = dotenv.env['LAST_NAME'] ?? '';
  final String password = dotenv.env['PASSWORD'] ?? '';
  final bool? isLoggedIn;

  UserModel({this.isLoggedIn});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      isLoggedIn: json['isLoggedIn'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'isLoggedIn': isLoggedIn};
  }
}
