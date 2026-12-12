import 'package:flutter/material.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class EmptyBagWidget extends StatelessWidget {
  const EmptyBagWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.onPressed,
  });

  final String imagePath, title, subtitle, buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lightAccentColor,
              ),
              child: Image.asset(imagePath, height: size.height * 0.16),
            ),
            const SizedBox(height: 28),
            TitlesTextWidget(label: title, fontSize: 24),
            const SizedBox(height: 12),
            SubtitleTextWidget(
              label: subtitle,
              fontSize: 15,
              color: Colors.grey,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.lightCardColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: onPressed,
              child: Text(
                buttonText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
