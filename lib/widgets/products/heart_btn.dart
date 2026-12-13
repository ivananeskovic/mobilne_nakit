import 'package:flutter/material.dart';
import 'package:mobilnenakit/consts/app_colors.dart';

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
    return Container(
      decoration: BoxDecoration(color: widget.bkgColor, shape: BoxShape.circle),
      child: IconButton(
        style: IconButton.styleFrom(elevation: 10),
        onPressed: () {
          // Lista želja (WishlistProvider) se povezuje u narednom koraku.
        },
        icon: Icon(
          Icons.favorite_border_outlined,
          size: widget.size,
          color: AppColors.lightCardColor,
        ),
      ),
    );
  }
}
