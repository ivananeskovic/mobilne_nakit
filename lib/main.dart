import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/theme_data.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/order_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/providers/viewed_recently_provider.dart';
import 'package:mobilnenakit/providers/wishlist_provider.dart';
import 'package:mobilnenakit/screens/auth/forgot_password.dart';
import 'package:mobilnenakit/screens/auth/login.dart';
import 'package:mobilnenakit/screens/auth/register.dart';
import 'package:mobilnenakit/screens/inner_screen/orders/orders_screen.dart';
import 'package:mobilnenakit/screens/inner_screen/product_details.dart';
import 'package:mobilnenakit/screens/inner_screen/view_recently.dart';
import 'package:mobilnenakit/screens/inner_screen/wishlist.dart';
import 'package:mobilnenakit/screens/root_screen.dart';
import 'package:mobilnenakit/screens/search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => ViewedProdProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Prodavnica nakita',
        theme: Styles.themeData(context: context),
        // Omogućava prevlačenje lista i mišem (kada se aplikacija pokrene u browseru).
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
          },
        ),
        home: const LoginScreen(),
        routes: {
          RootScreen.routeName: (context) => const RootScreen(),
          SearchScreen.routName: (context) => const SearchScreen(),
          ProductDetailsScreen.routName: (context) =>
              const ProductDetailsScreen(),
          WishlistScreen.routName: (context) => const WishlistScreen(),
          ViewedRecentlyScreen.routName: (context) =>
              const ViewedRecentlyScreen(),
          LoginScreen.routeName: (context) => const LoginScreen(),
          RegisterScreen.routName: (context) => const RegisterScreen(),
          OrdersScreen.routeName: (context) => const OrdersScreen(),
          ForgotPasswordScreen.routeName: (context) =>
              const ForgotPasswordScreen(),
        },
      ),
    );
  }
}
