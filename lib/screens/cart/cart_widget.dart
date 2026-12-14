import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/models/cart_model.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/screens/cart/quantity_btm_sheet.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/products/heart_btn.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class CartWidget extends StatelessWidget {
  const CartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);
    final productsProvider = Provider.of<ProductsProvider>(context);
    final getCurrProduct = productsProvider.findByProductId(
      cartModel.productId,
    );
    final cartProvider = Provider.of<CartProvider>(context);
    return getCurrProduct == null
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.asset(
                    getCurrProduct.productImage,
                    height: 110,
                    width: 110,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Image.network(
                      getCurrProduct.productImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TitlesTextWidget(
                              label: getCurrProduct.productTitle,
                              fontSize: 17,
                              maxLines: 2,
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  cartProvider.removeOneItem(
                                    productId: getCurrProduct.productId,
                                  );
                                },
                                icon: const Icon(
                                  Icons.clear,
                                  color: AppColors.lightCardColor,
                                ),
                              ),
                              HeartButtonWidget(
                                productId: getCurrProduct.productId,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: SubtitleTextWidget(
                              label: MyAppFunctions.formatPrice(
                                getCurrProduct.productPrice,
                              ),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.lightCardColor,
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () async {
                              await showModalBottomSheet(
                                backgroundColor: Theme.of(context)
                                    .scaffoldBackgroundColor,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                  ),
                                ),
                                context: context,
                                builder: (context) {
                                  return QuantityBottomSheetWidget(
                                    cartModel: cartModel,
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.arrow_right),
                            label: Text("${cartModel.quantity}"),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(width: 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
