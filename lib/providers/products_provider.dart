import 'package:flutter/material.dart';
import 'package:mobilnenakit/models/product_model.dart';

class ProductsProvider with ChangeNotifier {
  List<ProductModel> get getProducts {
    return products;
  }

  ProductModel? findByProductId(String productId) {
    if (products.where((element) => element.productId == productId).isEmpty) {
      return null;
    }
    return products.firstWhere((element) => element.productId == productId);
  }

  List<ProductModel> findByCategory({required String categoryName}) {
    List<ProductModel> categoryList = products
        .where(
          (element) => element.productCategory.toLowerCase().contains(
            categoryName.toLowerCase(),
          ),
        )
        .toList();
    return categoryList;
  }

  List<ProductModel> searchQuery({
    required String searchText,
    required List<ProductModel> passedList,
  }) {
    List<ProductModel> searchList = passedList
        .where(
          (element) =>
              element.productTitle.toLowerCase().contains(
                searchText.toLowerCase(),
              ) ||
              element.productMaterial.toLowerCase().contains(
                searchText.toLowerCase(),
              ),
        )
        .toList();
    return searchList;
  }

  // Admin
  void addProduct(ProductModel product) {
    products.insert(0, product);
    notifyListeners();
  }

  void updateProduct(ProductModel product) {
    final index = products.indexWhere(
      (element) => element.productId == product.productId,
    );
    products[index] = product;
    notifyListeners();
  }

  void deleteProduct(String productId) {
    products.removeWhere((element) => element.productId == productId);
    notifyListeners();
  }

  // Privremeni podaci dok aplikacija nije povezana sa bazom podataka.
  // Lista je poredjana od najnovijeg ka najstarijem proizvodu.
  List<ProductModel> products = [
    // Prstenje
    ProductModel(
      productId: 'prsten-belo-zlato-dijamant',
      productTitle: 'Prsten od belog zlata sa dijamantom',
      productPrice: '64900.00',
      productCategory: 'Prstenje',
      productMaterial: 'Belo zlato 14k, dijamant',
      productDescription:
          'Elegantan prsten od belog zlata sa centralnim dijamantom i '
          'isprepletanim krakom posutim sitnim kamenčićima. Idealan za veridbu.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/78/Diamond_engagement_ring_in_a_twist_design.jpg/500px-Diamond_engagement_ring_in_a_twist_design.jpg',
      productQuantity: '5',
      createdAt: DateTime(2026, 12, 10),
    ),
    ProductModel(
      productId: 'ogrlica-beli-biseri',
      productTitle: 'Ogrlica od belih bisera',
      productPrice: '18900.00',
      productCategory: 'Ogrlice',
      productMaterial: 'Slatkovodni biseri, srebrna kopča',
      productDescription:
          'Klasična ogrlica od ručno nanizanih belih bisera. '
          'Bezvremenski komad koji se lako uklapa uz svečanu i svakodnevnu garderobu.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/af/White_pearl_necklace.jpg/500px-White_pearl_necklace.jpg',
      productQuantity: '8',
      createdAt: DateTime(2026, 12, 9),
    ),
    ProductModel(
      productId: 'mindjuse-paun-rubini',
      productTitle: 'Minđuše Paun sa rubinima',
      productPrice: '15400.00',
      productCategory: 'Minđuše',
      productMaterial: 'Pozlaćeno srebro, rubini',
      productDescription:
          'Upečatljive minđuše sa motivom pauna, ukrašene rubinima i '
          'visećim kapima. Savršene za posebne prilike.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1f/Peacock_ruby_stud_earrings_-_lumibella.jpg/500px-Peacock_ruby_stud_earrings_-_lumibella.jpg',
      productQuantity: '6',
      createdAt: DateTime(2026, 12, 8),
    ),
    ProductModel(
      productId: 'narukvica-srebro-privesci',
      productTitle: 'Srebrna narukvica sa privescima',
      productPrice: '9800.00',
      productCategory: 'Narukvice',
      productMaterial: 'Srebro 925, emajl',
      productDescription:
          'Razigrana srebrna narukvica sa raznobojnim privescima. '
          'Svaki privezak je ručno izrađen, pa je svaki komad jedinstven.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0c/Charm_Bracelet_made_by_SF_Bay_Area_Silver_Clay_Group.jpg/500px-Charm_Bracelet_made_by_SF_Bay_Area_Silver_Clay_Group.jpg',
      productQuantity: '10',
      createdAt: DateTime(2026, 12, 7),
    ),
    ProductModel(
      productId: 'prsten-zuti-safir',
      productTitle: 'Zlatni prsten sa žutim safirom',
      productPrice: '72500.00',
      productCategory: 'Prstenje',
      productMaterial: 'Žuto zlato 18k, safir, dijamanti',
      productDescription:
          'Prsten od žutog zlata sa četvrtasto brušenim žutim safirom i '
          'nizom dijamanata duž kraka.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e3/Engagement_ring_18K_yellow_gold_with_yellow_sapphire_and_diamonds.jpg/500px-Engagement_ring_18K_yellow_gold_with_yellow_sapphire_and_diamonds.jpg',
      productQuantity: '3',
      createdAt: DateTime(2026, 12, 6),
    ),
    ProductModel(
      productId: 'mindjuse-krunica',
      productTitle: 'Srebrne minđuše Krunica',
      productPrice: '3900.00',
      productCategory: 'Minđuše',
      productMaterial: 'Srebro 925',
      productDescription:
          'Sitne minđuše na šraf u obliku krunice. Diskretne i razigrane, '
          'za svakodnevno nošenje.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/dd/Silver_crown_stud_earrings_and_strawberries_by_ASQ.jpg/500px-Silver_crown_stud_earrings_and_strawberries_by_ASQ.jpg',
      productQuantity: '20',
      createdAt: DateTime(2026, 12, 5),
    ),
    ProductModel(
      productId: 'ogrlica-privezak-tirkiz',
      productTitle: 'Srebrna ogrlica sa priveskom',
      productPrice: '7600.00',
      productCategory: 'Ogrlice',
      productMaterial: 'Srebro 925, tirkiz',
      productDescription:
          'Uvijeni srebrni lanac sa ručno izrađenim priveskom ukrašenim '
          'tirkizom.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a2/Silver_necklace_with_a_Chai_Hamsa_pendant%2C_March_2024_15.jpg/500px-Silver_necklace_with_a_Chai_Hamsa_pendant%2C_March_2024_15.jpg',
      productQuantity: '12',
      createdAt: DateTime(2026, 12, 4),
    ),
    ProductModel(
      productId: 'narukvica-zlato-privesci',
      productTitle: 'Zlatna narukvica sa privescima',
      productPrice: '38500.00',
      productCategory: 'Narukvice',
      productMaterial: 'Žuto zlato 14k',
      productDescription: 'Narukvica od zlatnog lančića sa nizom zlatnih privezaka u retro stilu.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/15/Gold_charm_bracelet.JPG/500px-Gold_charm_bracelet.JPG',
      productQuantity: '4',
      createdAt: DateTime(2026, 12, 3),
    ),
    ProductModel(
      productId: 'prsten-starlight',
      productTitle: 'Prsten Starlight',
      productPrice: '54000.00',
      productCategory: 'Prstenje',
      productMaterial: 'Belo zlato 14k, dijamanti',
      productDescription:
          'Moderan širi prsten od belog zlata sa dijamantima utisnutim u '
          'površinu, poput zvezda na nebu.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/bb/Starlight_-_white_gold_ring_with_diamonds.jpg/500px-Starlight_-_white_gold_ring_with_diamonds.jpg',
      productQuantity: '4',
      createdAt: DateTime(2026, 12, 2),
    ),
    ProductModel(
      productId: 'mindjuse-cvet',
      productTitle: 'Srebrne minđuše Cvet',
      productPrice: '3200.00',
      productCategory: 'Minđuše',
      productMaterial: 'Oksidirano srebro 925',
      productDescription:
          'Minimalističke minđuše u obliku cveta, laganog dizajna, '
          'pogodne za svaki dan.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/83/Stud_earring_flower.JPG/500px-Stud_earring_flower.JPG',
      productQuantity: '25',
      createdAt: DateTime(2026, 12, 1),
    ),
    ProductModel(
      productId: 'mindjuse-visece-kap',
      productTitle: 'Viseće minđuše Kap',
      productPrice: '6700.00',
      productCategory: 'Minđuše',
      productMaterial: 'Srebro 925, sedef',
      productDescription:
          'Duge viseće minđuše sa tankom srebrnom šipkicom i sedefnom kapi. '
          'Elegantno izdužuju liniju vrata.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/97/Earrings_1.JPG/500px-Earrings_1.JPG',
      productQuantity: '9',
      createdAt: DateTime(2026, 11, 30),
    ),
    ProductModel(
      productId: 'ogrlica-barokni-biseri',
      productTitle: 'Duga ogrlica od baroknih bisera',
      productPrice: '24500.00',
      productCategory: 'Ogrlice',
      productMaterial: 'Morski barokni biseri, srebrna kopča',
      productDescription:
          'Duga ogrlica od morskih bisera nepravilnog, baroknog oblika. '
          'Može se nositi jednostruko ili dvostruko.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/82/Long_pearl_necklace_with_cultured_baroque_saltwater_pearls_1.jpg/500px-Long_pearl_necklace_with_cultured_baroque_saltwater_pearls_1.jpg',
      productQuantity: '5',
      createdAt: DateTime(2026, 11, 28),
    ),
    ProductModel(
      productId: 'narukvica-srebro-emajl',
      productTitle: 'Srebrna narukvica sa emajlom',
      productPrice: '21900.00',
      productCategory: 'Narukvice',
      productMaterial: 'Srebro 925, emajl',
      productDescription:
          'Široka kruta narukvica od srebra sa emajliranom scenom i '
          'ukrasnim ivicama, inspirisana klasičnom umetnošću.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/ca/European_-_Bangle_Bracelet_-_Walters_572143.jpg/500px-European_-_Bangle_Bracelet_-_Walters_572143.jpg',
      productQuantity: '2',
      createdAt: DateTime(2026, 11, 25),
    ),
    ProductModel(
      productId: 'prsten-ad-astra',
      productTitle: 'Prsten Ad Astra',
      productPrice: '42000.00',
      productCategory: 'Prstenje',
      productMaterial: 'Roze zlato 14k, dijamanti',
      productDescription:
          'Tanak prsten od roze zlata sa sitnim dijamantima. '
          'Odličan izbor za burmu ili poklon.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/af/Ad_Astra_-_gold_ring_with_diamonds.jpg/500px-Ad_Astra_-_gold_ring_with_diamonds.jpg',
      productQuantity: '7',
      createdAt: DateTime(2026, 11, 20),
    ),
    ProductModel(
      productId: 'ogrlica-cilibar',
      productTitle: 'Ogrlica od ćilibara',
      productPrice: '16800.00',
      productCategory: 'Ogrlice',
      productMaterial: 'Ćilibar, srebro',
      productDescription:
          'Ogrlica od krupnih zrna ćilibara toplih narandžastih tonova, '
          'sa srebrnim detaljima.',
      productImage: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/33/Moroccan_Berber_jewellery%2C_silver_and_amber.jpg/500px-Moroccan_Berber_jewellery%2C_silver_and_amber.jpg',
      productQuantity: '3',
      createdAt: DateTime(2026, 11, 15),
    ),
  ];
}
