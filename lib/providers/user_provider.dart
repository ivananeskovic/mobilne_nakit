import 'package:flutter/material.dart';
import 'package:mobilnenakit/models/user_model.dart';
import 'package:uuid/uuid.dart';

class UserProvider with ChangeNotifier {
  UserModel? userModel;
  UserModel? get getUserModel {
    return userModel;
  }

  // Za sada (bez baze) nalozi se čuvaju u memoriji: email -> lozinka.
  final Map<String, String> _passwords = {
    "ivana@nakit.rs": "Nakit123!",
    "admin@nakit.rs": "Admin123!",
  };

  final Map<String, UserModel> _users = {
    "ivana@nakit.rs": UserModel(
      userId: "1",
      userName: "Ivana Nešković",
      userImage: "",
      userEmail: "ivana@nakit.rs",
      userRole: "korisnik",
      createdAt: DateTime(2026, 11, 1),
      userCart: [],
      userWish: [],
    ),
    "admin@nakit.rs": UserModel(
      userId: "2",
      userName: "Administrator",
      userImage: "",
      userEmail: "admin@nakit.rs",
      userRole: "admin",
      createdAt: DateTime(2026, 11, 1),
      userCart: [],
      userWish: [],
    ),
  };

  bool login({required String email, required String password}) {
    final key = email.trim().toLowerCase();
    if (_passwords[key] != password) {
      return false;
    }
    userModel = _users[key];
    notifyListeners();
    return true;
  }

  bool register({
    required String name,
    required String email,
    required String password,
    required String image,
  }) {
    final key = email.trim().toLowerCase();
    if (_passwords.containsKey(key)) {
      return false;
    }
    _passwords[key] = password;
    _users[key] = UserModel(
      userId: const Uuid().v4(),
      userName: name.trim(),
      userImage: image,
      userEmail: key,
      userRole: "korisnik",
      createdAt: DateTime.now(),
      userCart: [],
      userWish: [],
    );
    userModel = _users[key];
    notifyListeners();
    return true;
  }

  void logout() {
    userModel = null;
    notifyListeners();
  }

  void updateImage(String image) {
    userModel!.userImage = image;
    notifyListeners();
  }

  void updateName(String name) {
    userModel!.userName = name;
    notifyListeners();
  }

  // Admin
  List<UserModel> get getUsers => _users.values.toList();

  void deleteUser(String email) {
    _users.remove(email);
    _passwords.remove(email);
    notifyListeners();
  }
}
