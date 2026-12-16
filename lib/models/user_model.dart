import 'package:flutter/material.dart';

class UserModel with ChangeNotifier {
  final String userId, userEmail, userRole;
  String userName, userImage;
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
