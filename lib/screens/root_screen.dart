import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/screens/cart/cart_screen.dart';
import 'package:mobilnenakit/screens/home_screen.dart';
import 'package:mobilnenakit/screens/profile_screen.dart';
import 'package:mobilnenakit/screens/search_screen.dart';

class RootScreen extends StatefulWidget {
  static const routeName = "/RootScreen";
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late List<Widget> screens;
  int currentScreen = 0;
  late PageController controller;
  @override
  void initState() {
    super.initState();
    screens = const [
      HomeScreen(),
      SearchScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.lightAccentColor,
        elevation: 10,
        height: kBottomNavigationBarHeight + 10,
        onDestinationSelected: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        destinations: [
          const NavigationDestination(
            selectedIcon: Icon(Icons.home, color: AppColors.lightCardColor),
            icon: Icon(Icons.home_outlined),
            label: "Početna",
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.search, color: AppColors.lightCardColor),
            icon: Icon(Icons.search_outlined),
            label: "Pretraga",
          ),
          NavigationDestination(
            selectedIcon: const Icon(
              Icons.shopping_bag,
              color: AppColors.lightCardColor,
            ),
            icon: Badge(
              backgroundColor: AppColors.lightCardColor,
              label: Text(cartProvider.getCartitems.length.toString()),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            label: "Korpa",
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.person, color: AppColors.lightCardColor),
            icon: Icon(Icons.person_outlined),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
