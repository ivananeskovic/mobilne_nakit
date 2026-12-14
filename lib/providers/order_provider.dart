import 'package:flutter/material.dart';
import 'package:mobilnenakit/models/order_model.dart';

class OrderProvider with ChangeNotifier {
  final List<OrdersModel> orders = [];
  List<OrdersModel> get getOrders => orders;

  // Za sada (bez baze) porudžbine se čuvaju u memoriji.
  void addOrder(OrdersModel order) {
    orders.insert(0, order);
    notifyListeners();
  }

  List<OrdersModel> findByUserId(String userId) {
    return orders.where((element) => element.userId == userId).toList();
  }

  // Admin
  void updateStatus({required OrdersModel order, required String status}) {
    order.orderStatus = status;
    notifyListeners();
  }
}
