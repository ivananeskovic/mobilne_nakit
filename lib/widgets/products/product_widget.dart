import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/providers/viewed_recently_provider.dart';
import 'package:mobilnenakit/screens/inner_screen/product_details.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/products/heart_btn.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({super.key, required this.productId});

  final String productId;
  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    final viewedProdProvider = Provider.of<ViewedProdProvider>(context);
    final getCurrProduct = productsProvider.findByProductId(widget.productId);
    return getCurrProduct == null
        ? const SizedBox.shrink()
        : GestureDetector(
            onTap: () async {
              viewedProdProvider.addOrRemoveFromViewedProd(
                productId: getCurrProduct.productId,
              );
              await Navigator.pushNamed(
                context,
                ProductDetailsScreen.routName,
                arguments: getCurrProduct.productId,
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(18.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18.0),
                          ),
                          child: Image.asset(
                            getCurrProduct.productImage,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.network(
                                  getCurrProduct.productImage,
                                  fit: BoxFit.cover,
                                ),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: HeartButtonWidget(
                            bkgColor: Colors.white.withValues(alpha: 0.9),
                            size: 18,
                            productId: getCurrProduct.productId,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          getCurrProduct.productCategory.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 10,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                            color: AppColors.lightPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          getCurrProduct.productTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: FittedBox(
                                child: SubtitleTextWidget(
                                  label: MyAppFunctions.formatPrice(
                                    getCurrProduct.productPrice,
                                  ),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.lightCardColor,
                                ),
                              ),
                            ),
                            Material(
                              borderRadius: BorderRadius.circular(12.0),
                              color: AppColors.lightPrimary,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12.0),
                                onTap: () {
                                  if (cartProvider.isProdinCart(
                                    productId: getCurrProduct.productId,
                                  )) {
                                    return;
                                  }
                                  cartProvider.addProductToCart(
                                    productId: getCurrProduct.productId,
                                    context: context,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Icon(
                                    cartProvider.isProdinCart(
                                          productId: getCurrProduct.productId,
                                        )
                                        ? Icons.check
                                        : Icons.add_shopping_cart_outlined,
                                    size: 18,
                                    color: Colors.white,
                                  ),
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
            ),
          );
  }
}
