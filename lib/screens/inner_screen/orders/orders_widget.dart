import 'package:flutter/material.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/models/order_model.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class OrdersWidget extends StatelessWidget {
  const OrdersWidget({super.key, required this.ordersModel});
  final OrdersModel ordersModel;

  @override
  Widget build(BuildContext context) {
    final date = ordersModel.orderDate;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              ordersModel.imageUrl,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Image.network(ordersModel.imageUrl, fit: BoxFit.cover),
            ),
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitlesTextWidget(
                    label: ordersModel.productTitle,
                    maxLines: 2,
                    fontSize: 15,
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const TitlesTextWidget(label: 'Cena: ', fontSize: 15),
                      Flexible(
                        child: SubtitleTextWidget(
                          label: MyAppFunctions.formatPrice(ordersModel.price),
                          fontSize: 15,
                          color: AppColors.lightCardColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  SubtitleTextWidget(
                    label: "Količina: ${ordersModel.quantity}",
                    fontSize: 15,
                  ),
                  const SizedBox(height: 5),
                  SubtitleTextWidget(
                    label: "Datum: ${date.day}.${date.month}.${date.year}.",
                    fontSize: 15,
                  ),
                  const SizedBox(height: 5),
                  SubtitleTextWidget(
                    label: "Status: ${ordersModel.orderStatus}",
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: ordersModel.orderStatus == "Isporučeno"
                        ? Colors.green
                        : Colors.orange,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
