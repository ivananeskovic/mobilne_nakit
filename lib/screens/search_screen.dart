import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/app_colors.dart';
import 'package:mobilnenakit/consts/app_constants.dart';
import 'package:mobilnenakit/models/product_model.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/products/product_widget.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class SearchScreen extends StatefulWidget {
  static const routName = "/SearchScreen";
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchTextController;
  // null znači da su izabrane sve kategorije
  String? selectedCategory;
  bool _isCategoryInitialized = false;

  @override
  void initState() {
    searchTextController = TextEditingController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // Kategorija koja je prosleđena klikom na početnoj strani
    if (!_isCategoryInitialized) {
      selectedCategory = ModalRoute.of(context)?.settings.arguments as String?;
      _isCategoryInitialized = true;
    }
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final double contentWidth = size.width > 1100 ? 1100 : size.width;
    final productsProvider = Provider.of<ProductsProvider>(context);
    List<ProductModel> productList = selectedCategory == null
        ? productsProvider.getProducts
        : productsProvider.findByCategory(categoryName: selectedCategory!);
    List<ProductModel> productListSearch = searchTextController.text.isEmpty
        ? productList
        : productsProvider.searchQuery(
            searchText: searchTextController.text,
            passedList: productList,
          );
    final bool openedFromCategory = Navigator.of(context).canPop();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: openedFromCategory
              ? const BackButton()
              : Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset("${AssetsManager.imagePath}/logo.png"),
                ),
          title: Text(selectedCategory ?? "Pretraga"),
        ),
        body: Center(
          child: SizedBox(
            width: contentWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10.0),
                  // Polje za pretragu
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: searchTextController,
                      decoration: InputDecoration(
                        hintText: "Pretražite nakit ili materijal...",
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.lightCardColor,
                        ),
                        suffixIcon: searchTextController.text.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  setState(() {
                                    FocusScope.of(context).unfocus();
                                    searchTextController.clear();
                                  });
                                },
                                icon: const Icon(
                                  Icons.clear,
                                  color: AppColors.lightCardColor,
                                ),
                              ),
                      ),
                      onChanged: (value) {
                        setState(() {});
                      },
                      onSubmitted: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                  const SizedBox(height: 14.0),
                  // Filter po kategorijama
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _categoryChip(label: "Sve", category: null),
                        ...AppConstants.categoriesList.map(
                          (category) => _categoryChip(
                            label: category.name,
                            category: category.name,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14.0),
                  SubtitleTextWidget(
                    label: "Pronađeno: ${productListSearch.length}",
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 10.0),
                  Expanded(
                    child: productListSearch.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.search_off_rounded,
                                  size: 70,
                                  color: AppColors.lightPrimary,
                                ),
                                SizedBox(height: 12),
                                TitlesTextWidget(
                                  label: "Nema pronađenih proizvoda",
                                ),
                                SizedBox(height: 6),
                                SubtitleTextWidget(
                                  label: "Pokušajte sa drugim pojmom",
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.only(bottom: 20),
                            itemCount: productListSearch.length,
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 240,
                                  mainAxisSpacing: 14,
                                  crossAxisSpacing: 14,
                                  mainAxisExtent: 280,
                                ),
                            itemBuilder: (context, index) {
                              return ProductWidget(
                                productId: productListSearch[index].productId,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryChip({required String label, required String? category}) {
    final bool isSelected = selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        showCheckmark: false,
        selectedColor: AppColors.lightCardColor,
        backgroundColor: Colors.white,
        side: BorderSide(
          color: isSelected ? AppColors.lightCardColor : Colors.black12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppColors.lightTextColor,
          fontWeight: FontWeight.w600,
        ),
        onSelected: (_) {
          setState(() {
            selectedCategory = category;
          });
        },
      ),
    );
  }
}
