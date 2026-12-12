import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';

class CategoryRoundedWidget extends StatelessWidget {
  final String image, name;
  const CategoryRoundedWidget({
    super.key,
    required this.image,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final count = productsProvider.findByCategory(categoryName: name).length;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, SearchScreen.routName, arguments: name);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, AppColors.lightAccentColor],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.lightPrimary.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final imageSize = constraints.maxWidth.clamp(48.0, 110.0);
                return Image.asset(image, height: imageSize, width: imageSize);
              },
            ),
            const SizedBox(height: 10),
            FittedBox(
              child: SubtitleTextWidget(
                label: name,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            FittedBox(
              child: SubtitleTextWidget(
                label: "$count proizvoda",
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
