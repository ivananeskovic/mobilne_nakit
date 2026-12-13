import 'package:flutter/material.dart';
import 'package:mobilnenakit/models/wishlist_model.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class WishlistProvider with ChangeNotifier {
  final Map<String, WishlistModel> _wishlistItems = {};

  // Local
  Map<String, WishlistModel> get getWishlists {
    return _wishlistItems;
  }

  void addOrRemoveFromWishlist({
    required String productId,
    required BuildContext context,
  }) {
    final user = Provider.of<UserProvider>(context, listen: false).getUserModel;
    if (user == null) {
      MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: "Prvo se prijavite",
        fct: () {},
      );
      return;
    }
    if (_wishlistItems.containsKey(productId)) {
      _wishlistItems.remove(productId);
    } else {
      _wishlistItems.putIfAbsent(
        productId,
        () =>
            WishlistModel(wishlistId: const Uuid().v4(), productId: productId),
      );
    }
    notifyListeners();
  }

  bool isProdinWishlist({required String productId}) {
    return _wishlistItems.containsKey(productId);
  }

  void clearLocalWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}
