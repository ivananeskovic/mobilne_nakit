import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/screens/admin/edit_upload_product_form.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class AdminProductsScreen extends StatelessWidget {
  static const routeName = '/AdminProductsScreen';
  const AdminProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final products = productsProvider.getProducts;
    return Scaffold(
      appBar: AppBar(title: Text("Proizvodi (${products.length})")),
      body: ListView.separated(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              Navigator.pushNamed(
                context,
                EditOrUploadProductScreen.routeName,
                arguments: products[index],
              );
            },
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                products[index].productImage,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image.network(
                  products[index].productImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: TitlesTextWidget(
              label: products[index].productTitle,
              fontSize: 15,
              maxLines: 2,
            ),
            subtitle: SubtitleTextWidget(
              label: MyAppFunctions.formatPrice(products[index].productPrice),
              fontSize: 14,
            ),
            trailing: const Icon(Icons.edit_outlined),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
    );
  }
}
