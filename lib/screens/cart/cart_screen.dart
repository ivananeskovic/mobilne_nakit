import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/models/order_model.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/order_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:mobilnenakit/screens/cart/bottom_checkout.dart';
import 'package:mobilnenakit/screens/cart/cart_widget.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/empty_bag.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return cartProvider.getCartitems.isEmpty
        ? Scaffold(
            body: EmptyBagWidget(
              imagePath: "${AssetsManager.imagePath}/bag/checkout.png",
              title: "Vaša korpa je prazna",
              subtitle:
                  "Izgleda da još niste dodali\nnijedan proizvod u korpu.",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            ),
          )
        : Scaffold(
            bottomSheet: CartBottomSheetWidget(
              function: () async {
                await confirmOrder(cartProvider: cartProvider);
              },
            ),
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset("${AssetsManager.imagePath}/logo.png"),
              ),
              title: Text("Korpa (${cartProvider.getCartitems.length})"),
              actions: [
                IconButton(
                  onPressed: () {
                    MyAppFunctions.showErrorOrWarningDialog(
                      isError: false,
                      context: context,
                      subtitle: "Isprazniti korpu?",
                      fct: () {
                        cartProvider.clearLocalCart();
                      },
                    );
                  },
                  icon: const Icon(Icons.delete_forever_rounded),
                ),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartProvider.getCartitems.length,
                    itemBuilder: (context, index) {
                      return ChangeNotifierProvider.value(
                        value: cartProvider.getCartitems.values.toList()[index],
                        child: const CartWidget(),
                      );
                    },
                  ),
                ),
                const SizedBox(height: kBottomNavigationBarHeight + 10),
              ],
            ),
          );
  }

  // Pregled porudžbine pre poručivanja
  Future<void> confirmOrder({required CartProvider cartProvider}) async {
    final productsProvider = Provider.of<ProductsProvider>(
      context,
      listen: false,
    );
    String items = "";
    cartProvider.getCartitems.forEach((key, value) {
      final product = productsProvider.findByProductId(value.productId);
      if (product == null) return;
      items += "${product.productTitle} x ${value.quantity}\n";
    });
    final total = cartProvider.getTotal(productsProvider: productsProvider);
    await MyAppFunctions.showErrorOrWarningDialog(
      context: context,
      subtitle:
          "Pregled porudžbine\n\n$items\nUkupno: ${MyAppFunctions.formatPrice(total.toString())}",
      isError: false,
      fct: () {
        placeOrder(cartProvider: cartProvider);
      },
    );
  }

  Future<void> placeOrder({required CartProvider cartProvider}) async {
    final productProvider = Provider.of<ProductsProvider>(
      context,
      listen: false,
    );
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final user = Provider.of<UserProvider>(context, listen: false).getUserModel;
    if (user == null) {
      return;
    }
    cartProvider.getCartitems.forEach((key, value) {
      final getCurrProduct = productProvider.findByProductId(value.productId);
      if (getCurrProduct == null) return;
      orderProvider.addOrder(
        OrdersModel(
          orderId: const Uuid().v4(),
          userId: user.userId,
          productId: value.productId,
          productTitle: getCurrProduct.productTitle,
          userName: user.userName,
          price: (double.parse(getCurrProduct.productPrice) * value.quantity)
              .toString(),
          imageUrl: getCurrProduct.productImage,
          quantity: value.quantity.toString(),
          orderDate: DateTime.now(),
          orderStatus: "Na čekanju",
        ),
      );
    });
    cartProvider.clearLocalCart();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Hvala! Vaša porudžbina je primljena.")),
    );
  }
}
