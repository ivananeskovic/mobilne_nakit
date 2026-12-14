import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/order_provider.dart';
import 'package:mobilnenakit/screens/inner_screen/orders/orders_widget.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class AdminOrdersScreen extends StatelessWidget {
  static const routeName = '/AdminOrdersScreen';
  const AdminOrdersScreen({super.key});

  static const List<String> statuses = ["Na čekanju", "Poslato", "Isporučeno"];

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final orders = orderProvider.getOrders;
    return Scaffold(
      appBar: AppBar(title: Text("Sve porudžbine (${orders.length})")),
      body: orders.isEmpty
          ? const Center(child: TitlesTextWidget(label: "Još nema porudžbina"))
          : ListView.separated(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Column(
                  children: [
                    OrdersWidget(ordersModel: order),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        children: [
                          SubtitleTextWidget(
                            label: "Kupac: ${order.userName}",
                            fontSize: 15,
                          ),
                          DropdownButton<String>(
                            value: order.orderStatus,
                            items: statuses
                                .map(
                                  (status) => DropdownMenuItem(
                                    value: status,
                                    child: Text(status),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              orderProvider.updateStatus(
                                order: order,
                                status: value!,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
    );
  }
}
