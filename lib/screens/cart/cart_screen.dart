import 'package:flutter/material.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/empty_bag.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset("${AssetsManager.imagePath}/logo.png"),
        ),
        title: const Text("Korpa"),
      ),
      body: EmptyBagWidget(
        imagePath: "${AssetsManager.imagePath}/bag/checkout.png",
        title: "Vaša korpa je prazna",
        subtitle: "Izgleda da još niste dodali\nnijedan proizvod u korpu.",
        buttonText: "Pogledaj ponudu",
        onPressed: () {
          Navigator.pushNamed(context, SearchScreen.routName);
        },
      ),
    );
  }
}
