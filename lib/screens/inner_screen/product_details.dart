import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/products/heart_btn.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const routName = "/ProductDetailsScreen";
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final productsProvider = Provider.of<ProductsProvider>(context);
    String? productId = ModalRoute.of(context)!.settings.arguments as String?;
    final getCurrProduct = productsProvider.findByProductId(productId ?? "");
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: const Text("Prodavnica nakita"),
      ),
      body: getCurrProduct == null
          ? const SizedBox.shrink()
          : SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  // Na širokom ekranu (browser) sadržaj ostaje centriran.
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            getCurrProduct.productImage,
                            height: size.height * 0.38,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.network(
                                  getCurrProduct.productImage,
                                  fit: BoxFit.cover,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: TitlesTextWidget(
                                    label: getCurrProduct.productTitle,
                                    fontSize: 22,
                                    maxLines: 3,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                SubtitleTextWidget(
                                  label: MyAppFunctions.formatPrice(
                                    getCurrProduct.productPrice,
                                  ),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.lightCardColor,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                HeartButtonWidget(
                                  bkgColor: AppColors.lightAccentColor,
                                  productId: getCurrProduct.productId,
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: SizedBox(
                                    height: kBottomNavigationBarHeight - 10,
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppColors.lightCardColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            30.0,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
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
                                      icon: Icon(
                                        cartProvider.isProdinCart(
                                              productId:
                                                  getCurrProduct.productId,
                                            )
                                            ? Icons.check
                                            : Icons.add_shopping_cart,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        cartProvider.isProdinCart(
                                              productId:
                                                  getCurrProduct.productId,
                                            )
                                            ? "U korpi"
                                            : "Dodaj u korpu",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 25),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const TitlesTextWidget(label: "O proizvodu"),
                                const SizedBox(width: 12),
                                Flexible(
                                  child: SubtitleTextWidget(
                                    label:
                                        "U kategoriji ${getCurrProduct.productCategory}",
                                    fontSize: 14,
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            SubtitleTextWidget(
                              label:
                                  "Materijal: ${getCurrProduct.productMaterial}",
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 10),
                            SubtitleTextWidget(
                              label: getCurrProduct.productDescription,
                              fontSize: 15,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
