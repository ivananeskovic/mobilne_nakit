import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/order_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/providers/wishlist_provider.dart';
import 'package:mobilnenakit/screens/admin/admin_orders_screen.dart';
import 'package:mobilnenakit/screens/admin/admin_products_screen.dart';
import 'package:mobilnenakit/screens/admin/admin_users_screen.dart';
import 'package:mobilnenakit/screens/admin/edit_upload_product_form.dart';
import 'package:mobilnenakit/screens/auth/login.dart';
import 'package:mobilnenakit/screens/profile_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class DashboardScreen extends StatelessWidget {
  static const routeName = '/DashboardScreen';
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final orderProvider = Provider.of<OrderProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("${AssetsManager.imagePath}/logo.png"),
        ),
        title: const Text("Admin panel"),
        actions: [
          IconButton(
            onPressed: () async {
              await MyAppFunctions.showErrorOrWarningDialog(
                context: context,
                subtitle: "Da li ste sigurni da želite da se odjavite?",
                isError: false,
                fct: () {
                  userProvider.logout();
                  Provider.of<CartProvider>(
                    context,
                    listen: false,
                  ).clearLocalCart();
                  Provider.of<WishlistProvider>(
                    context,
                    listen: false,
                  ).clearLocalWishlist();
                },
              );
              if (!context.mounted || userProvider.getUserModel != null) {
                return;
              }
              Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.routeName,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14.0),
        children: [
          const TitlesTextWidget(label: "Upravljanje prodavnicom"),
          const SizedBox(height: 10),
          CustomListTile(
            imagePath: "${AssetsManager.imagePath}/categories/ring.png",
            text: "Proizvodi (${productsProvider.getProducts.length})",
            function: () {
              Navigator.pushNamed(context, AdminProductsScreen.routeName);
            },
          ),
          CustomListTile(
            imagePath: "${AssetsManager.imagePath}/bag/checkout.png",
            text: "Dodaj novi proizvod",
            function: () {
              Navigator.pushNamed(context, EditOrUploadProductScreen.routeName);
            },
          ),
          CustomListTile(
            imagePath: "${AssetsManager.imagePath}/bag/order.png",
            text: "Porudžbine (${orderProvider.getOrders.length})",
            function: () {
              Navigator.pushNamed(context, AdminOrdersScreen.routeName);
            },
          ),
          CustomListTile(
            imagePath: "${AssetsManager.imagePath}/logo.png",
            text: "Korisnici (${userProvider.getUsers.length})",
            function: () {
              Navigator.pushNamed(context, AdminUsersScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
