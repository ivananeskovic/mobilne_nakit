import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/wishlist_provider.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/empty_bag.dart';
import 'package:mobilnenakit/widgets/products/product_widget.dart';

class WishlistScreen extends StatelessWidget {
  static const routName = "/WishlistScreen";
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    return wishlistProvider.getWishlists.isEmpty
        ? Scaffold(
            appBar: AppBar(title: const Text("Lista želja")),
            body: EmptyBagWidget(
              imagePath: "${AssetsManager.imagePath}/bag/wishlist.png",
              title: "Vaša lista želja je prazna",
              subtitle: "Dodajte nakit koji vam se dopada\nklikom na srce.",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            ),
          )
        : Scaffold(
            appBar: AppBar(
              title: Text(
                "Lista želja (${wishlistProvider.getWishlists.length})",
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    MyAppFunctions.showErrorOrWarningDialog(
                      isError: false,
                      context: context,
                      subtitle: "Isprazniti listu želja?",
                      fct: () {
                        wishlistProvider.clearLocalWishlist();
                      },
                    );
                  },
                  icon: const Icon(Icons.delete_forever_rounded),
                ),
              ],
            ),
            body: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: wishlistProvider.getWishlists.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 280,
              ),
              itemBuilder: (context, index) {
                return ProductWidget(
                  productId: wishlistProvider.getWishlists.values
                      .toList()[index]
                      .productId,
                );
              },
            ),
          );
  }
}
