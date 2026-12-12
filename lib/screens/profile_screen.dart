import 'package:flutter/material.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset("${AssetsManager.imagePath}/logo.png"),
        ),
        title: const Text("Profil"),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 56,
                backgroundColor: AppColors.lightAccentColor,
                child: Icon(
                  Icons.person_outline,
                  size: 60,
                  color: AppColors.lightCardColor,
                ),
              ),
              SizedBox(height: 24),
              TitlesTextWidget(label: "Dobro došli!", fontSize: 24),
              SizedBox(height: 10),
              SubtitleTextWidget(
                label: "Ovde će se nalaziti vaš profil, lista želja\ni istorija porudžbina.",
                fontSize: 15,
                color: Colors.grey,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
