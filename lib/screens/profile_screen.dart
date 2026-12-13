import 'package:flutter/material.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/screens/inner_screen/view_recently.dart';
import 'package:mobilnenakit/screens/inner_screen/wishlist.dart';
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.lightAccentColor,
                  child: Icon(
                    Icons.person_outline,
                    size: 50,
                    color: AppColors.lightCardColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Center(child: TitlesTextWidget(label: "Dobro došli!")),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 5),
              const TitlesTextWidget(label: "Opšte"),
              const SizedBox(height: 10),
              CustomListTile(
                imagePath: "${AssetsManager.imagePath}/bag/wishlist.png",
                text: "Lista želja",
                function: () {
                  Navigator.pushNamed(context, WishlistScreen.routName);
                },
              ),
              CustomListTile(
                imagePath: "${AssetsManager.imagePath}/profile/repeat.png",
                text: "Nedavno pregledano",
                function: () {
                  Navigator.pushNamed(context, ViewedRecentlyScreen.routName);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.imagePath,
    required this.text,
    required this.function,
  });
  final String imagePath, text;
  final Function function;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        function();
      },
      title: SubtitleTextWidget(label: text),
      leading: Image.asset(imagePath, height: 34),
      trailing: const Icon(Icons.arrow_forward_ios_rounded),
    );
  }
}
