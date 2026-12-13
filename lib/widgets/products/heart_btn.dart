import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/providers/wishlist_provider.dart';

class HeartButtonWidget extends StatefulWidget {
  const HeartButtonWidget({
    super.key,
    this.bkgColor = Colors.transparent,
    this.size = 20,
    required this.productId,
  });
  final Color bkgColor;
  final double size;
  final String productId;

  @override
  State<HeartButtonWidget> createState() => _HeartButtonWidgetState();
}

class _HeartButtonWidgetState extends State<HeartButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final wishlistsProvider = Provider.of<WishlistProvider>(context);
    return Container(
      decoration: BoxDecoration(color: widget.bkgColor, shape: BoxShape.circle),
      child: IconButton(
        style: IconButton.styleFrom(elevation: 10),
        onPressed: () {
          wishlistsProvider.addOrRemoveFromWishlist(
            productId: widget.productId,
            context: context,
          );
        },
        icon: Icon(
          wishlistsProvider.isProdinWishlist(productId: widget.productId)
              ? Icons.favorite
              : Icons.favorite_border_outlined,
          size: widget.size,
          color: wishlistsProvider.isProdinWishlist(productId: widget.productId)
              ? AppColors.lightPrimary
              : AppColors.lightCardColor,
        ),
      ),
    );
  }
}
