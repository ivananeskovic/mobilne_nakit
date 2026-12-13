import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/order_provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/screens/inner_screen/orders/orders_widget.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/empty_bag.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class OrdersScreen extends StatelessWidget {
  static const routeName = '/OrderScreen';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ordersProvider = Provider.of<OrderProvider>(context);
    final userModel = Provider.of<UserProvider>(context).getUserModel;
    final orders = userModel == null
        ? []
        : ordersProvider.findByUserId(userModel.userId);
    return Scaffold(
      appBar: AppBar(
        title: TitlesTextWidget(label: 'Porudžbine (${orders.length})'),
      ),
      body: orders.isEmpty
          ? EmptyBagWidget(
              imagePath: "${AssetsManager.imagePath}/bag/order.png",
              title: "Još nemate nijednu porudžbinu",
              subtitle: "",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            )
          : ListView.separated(
              itemCount: orders.length,
              itemBuilder: (ctx, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 6,
                  ),
                  child: OrdersWidget(ordersModel: orders[index]),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const Divider();
              },
            ),
    );
  }
}
