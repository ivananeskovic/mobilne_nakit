import 'package:flutter/material.dart';

class UserModel with ChangeNotifier {
  final String userId, userName, userEmail, userRole;
  String userImage;
  final DateTime createdAt;
  final List userCart, userWish;
  UserModel({
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.userEmail,
    required this.userRole,
    required this.createdAt,
    required this.userCart,
    required this.userWish,
  });
}
