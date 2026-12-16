import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/consts/validator.dart';
import 'package:mobilnenakit/models/user_model.dart';
import 'package:mobilnenakit/providers/cart_provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/providers/wishlist_provider.dart';
import 'package:mobilnenakit/screens/auth/login.dart';
import 'package:mobilnenakit/screens/inner_screen/orders/orders_screen.dart';
import 'package:mobilnenakit/screens/inner_screen/view_recently.dart';
import 'package:mobilnenakit/screens/inner_screen/wishlist.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> localImagePicker() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final ImagePicker imagePicker = ImagePicker();
    await MyAppFunctions.imagePickerDialog(
      context: context,
      galleryFCT: () async {
        final image = await imagePicker.pickImage(source: ImageSource.gallery);
        if (image != null) userProvider.updateImage(image.path);
      },
      removeFCT: () {
        userProvider.updateImage("");
      },
    );
  }

  Future<void> editName() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final formKey = GlobalKey<FormState>();
    String name = userProvider.getUserModel!.userName;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Izmena imena"),
        content: Form(
          key: formKey,
          child: TextFormField(
            initialValue: name,
            onChanged: (value) => name = value.trim(),
            validator: (value) => MyValidators.displayNamevalidator(name),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Otkaži"),
          ),
          TextButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              userProvider.updateName(name);
              Navigator.pop(context);
            },
            child: const Text("Sačuvaj"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    UserModel? userModel = userProvider.getUserModel;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset("${AssetsManager.imagePath}/logo.png"),
        ),
        title: const Text("Profil"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: userModel == null ? true : false,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: TitlesTextWidget(
                  label: "Prijavite se za neograničen pristup",
                ),
              ),
            ),
            userModel == null
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: localImagePicker,
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.lightAccentColor,
                            backgroundImage: userModel.userImage.isEmpty
                                ? null
                                : kIsWeb
                                ? NetworkImage(userModel.userImage)
                                : FileImage(File(userModel.userImage)),
                            child: userModel.userImage.isEmpty
                                ? const Icon(
                                    Icons.person_outline,
                                    size: 34,
                                    color: AppColors.lightCardColor,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitlesTextWidget(label: userModel.userName),
                              const SizedBox(height: 6),
                              SubtitleTextWidget(label: userModel.userEmail),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: editName,
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ],
                    ),
                  ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const SizedBox(height: 5),
                  const TitlesTextWidget(label: "Opšte"),
                  const SizedBox(height: 10),
                  Visibility(
                    visible: userModel == null ? false : true,
                    child: CustomListTile(
                      imagePath: "${AssetsManager.imagePath}/bag/checkout.png",
                      text: "Porudžbine",
                      function: () {
                        Navigator.pushNamed(context, OrdersScreen.routeName);
                      },
                    ),
                  ),
                  Visibility(
                    visible: userModel == null ? false : true,
                    child: CustomListTile(
                      imagePath: "${AssetsManager.imagePath}/bag/wishlist.png",
                      text: "Lista želja",
                      function: () {
                        Navigator.pushNamed(context, WishlistScreen.routName);
                      },
                    ),
                  ),
                  CustomListTile(
                    imagePath: "${AssetsManager.imagePath}/profile/repeat.png",
                    text: "Nedavno pregledano",
                    function: () {
                      Navigator.pushNamed(
                        context,
                        ViewedRecentlyScreen.routName,
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  const Divider(thickness: 2),
                ],
              ),
            ),
            Center(
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (userModel == null) {
                    Navigator.pushNamed(context, LoginScreen.routeName);
                  } else {
                    await MyAppFunctions.showErrorOrWarningDialog(
                      context: context,
                      subtitle: "Da li ste sigurni da želite da se odjavite?",
                      isError: false,
                      fct: () {
                        userProvider.logout();
                        Provider.of<CartProvider>(
                          context,
                          listen: false,
                        ).clearLocalCart();
                        Provider.of<WishlistProvider>(
                          context,
                          listen: false,
                        ).clearLocalWishlist();
                      },
                    );
                    // Posle zatvaranja dijaloga, ako je korisnik odjavljen,
                    // vraćamo se na prijavu.
                    if (!context.mounted || userProvider.getUserModel != null) {
                      return;
                    }
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      LoginScreen.routeName,
                      (route) => false,
                    );
                  }
                },
                icon: Icon(userModel == null ? Icons.login : Icons.logout),
                label: Text(userModel == null ? "Prijava" : "Odjava"),
              ),
            ),
            const SizedBox(height: 20),
          ],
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
