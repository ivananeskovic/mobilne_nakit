import 'package:mobilnenakit/models/categories_model.dart';
import 'package:mobilnenakit/services/assets_manager.dart';

class AppConstants {
  static List<String> bannersImages = [
    "${AssetsManager.imagePath}/banners/nakit.jpg",
    "${AssetsManager.imagePath}/banners/nakit2.jpg",
  ];

  static List<String> bannersTitles = [
    "Kolekcija bisera",
    "Zlato i drago kamenje",
  ];

  static List<String> bannersSubtitles = [
    "Bezvremenska elegancija za svaki dan",
    "Prstenje za posebne trenutke",
  ];

  static List<CategoriesModel> categoriesList = [
    CategoriesModel(
      id: "${AssetsManager.imagePath}/categories/ring.png",
      name: "Prstenje",
      image: "${AssetsManager.imagePath}/categories/ring.png",
    ),
    CategoriesModel(
      id: "${AssetsManager.imagePath}/categories/necklace.png",
      name: "Ogrlice",
      image: "${AssetsManager.imagePath}/categories/necklace.png",
    ),
    CategoriesModel(
      id: "${AssetsManager.imagePath}/categories/bracelet.png",
      name: "Narukvice",
      image: "${AssetsManager.imagePath}/categories/bracelet.png",
    ),
    CategoriesModel(
      id: "${AssetsManager.imagePath}/categories/earrings.png",
      name: "Minđuše",
      image: "${AssetsManager.imagePath}/categories/earrings.png",
    ),
  ];
}
