import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/consts/app_constants.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/products/ctg_rounded_widget.dart';
import 'package:mobilnenakit/widgets/products/latest_arrival.dart';
import 'package:mobilnenakit/widgets/products/product_widget.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final productProvider = Provider.of<ProductsProvider>(context);
    // Na širokim ekranima (npr. u browseru) sadržaj se centrira.
    final double contentWidth = size.width > 1100 ? 1100 : size.width;
    final double bannerHeight = (contentWidth * 0.45).clamp(180.0, 380.0);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset("${AssetsManager.imagePath}/logo.png"),
        ),
        title: const Text("Prodavnica nakita"),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: contentWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  const Center(
                    child: SubtitleTextWidget(
                      label: "Pronađite nakit za svaku priliku",
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Baneri
                  SizedBox(
                    height: bannerHeight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Swiper(
                        autoplay: true,
                        autoplayDelay: 4000,
                        itemBuilder: (BuildContext context, int index) {
                          return _bannerItem(
                            index: index,
                            bannerHeight: bannerHeight,
                            contentWidth: contentWidth,
                          );
                        },
                        itemCount: AppConstants.bannersImages.length,
                        pagination: const SwiperPagination(
                          builder: DotSwiperPaginationBuilder(
                            size: 7,
                            activeSize: 10,
                            activeColor: AppColors.lightPrimary,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  // Prednosti prodavnice
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightAccentColor,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        _infoItem(
                          Icons.local_shipping_outlined,
                          "Brza dostava",
                          "na kućnu adresu",
                        ),
                        _infoItem(
                          Icons.workspace_premium_outlined,
                          "Garancija",
                          "na sav nakit",
                        ),
                        _infoItem(
                          Icons.card_giftcard_outlined,
                          "Poklon",
                          "pakovanje",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26.0),
                  // Kategorije
                  const TitlesTextWidget(label: "Kategorije"),
                  const SizedBox(height: 14.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                      AppConstants.categoriesList.length,
                      (index) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right:
                                  index ==
                                      AppConstants.categoriesList.length - 1
                                  ? 0
                                  : 10,
                            ),
                            child: CategoryRoundedWidget(
                              image: AppConstants.categoriesList[index].image,
                              name: AppConstants.categoriesList[index].name,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 26.0),
                  // Najnovije u ponudi
                  Visibility(
                    visible: productProvider.getProducts.isNotEmpty,
                    child: const TitlesTextWidget(label: "Najnovije u ponudi"),
                  ),
                  const SizedBox(height: 10.0),
                  Visibility(
                    visible: productProvider.getProducts.isNotEmpty,
                    child: SizedBox(
                      height: 236,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        itemCount: productProvider.getProducts.length < 6
                            ? productProvider.getProducts.length
                            : 6,
                        itemBuilder: (context, index) {
                          return ChangeNotifierProvider.value(
                            value: productProvider.getProducts[index],
                            child: const LatestArrivalProductsWidget(),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 26.0),
                  // Sva ponuda
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: TitlesTextWidget(label: "Sva ponuda"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, SearchScreen.routName);
                        },
                        child: Text(
                          "Pogledaj sve (${productProvider.getProducts.length})",
                          style: const TextStyle(
                            color: AppColors.lightCardColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14.0),
                  GridView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: productProvider.getProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 240,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          mainAxisExtent: 280,
                        ),
                    itemBuilder: (context, index) {
                      return ProductWidget(
                        productId: productProvider.getProducts[index].productId,
                      );
                    },
                  ),
                  const SizedBox(height: 30.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _bannerItem({
    required int index,
    required double bannerHeight,
    required double contentWidth,
  }) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppConstants.bannersImages[index], fit: BoxFit.cover),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.black.withValues(alpha: 0.7),
                Colors.black.withValues(alpha: 0.05),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightPrimary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "NOVA KOLEKCIJA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: contentWidth * 0.55,
                child: Text(
                  AppConstants.bannersTitles[index],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: bannerHeight > 260 ? 36 : 24,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: contentWidth * 0.55,
                child: Text(
                  AppConstants.bannersSubtitles[index],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: bannerHeight > 260 ? 16 : 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoItem(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppColors.lightCardColor, size: 26),
          const SizedBox(height: 6),
          FittedBox(
            child: Text(
              title,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          FittedBox(
            child: Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
