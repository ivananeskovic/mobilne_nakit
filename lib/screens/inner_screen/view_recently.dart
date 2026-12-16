import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/viewed_recently_provider.dart';
import 'package:mobilnenakit/screens/search_screen.dart';
import 'package:mobilnenakit/services/assets_manager.dart';
import 'package:mobilnenakit/widgets/empty_bag.dart';
import 'package:mobilnenakit/widgets/products/product_widget.dart';

class ViewedRecentlyScreen extends StatelessWidget {
  static const routName = "/ViewedRecentlyScreen";
  const ViewedRecentlyScreen({super.key});

  @override
  
  Widget build(BuildContext context) {
    final viewedProdProvider = Provider.of<ViewedProdProvider>(context);
    return viewedProdProvider.getViewedProds.isEmpty
        ? Scaffold(
            appBar: AppBar(title: const Text("Nedavno pregledano")),
            body: EmptyBagWidget(
              imagePath: "${AssetsManager.imagePath}/profile/repeat.png",
              title: "Još niste pregledali nijedan proizvod",
              subtitle: "Ovde će se pojaviti nakit\nkoji ste otvorili.",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            ),
          )
        : Scaffold(
            appBar: AppBar(
              title: Text(
                "Nedavno pregledano (${viewedProdProvider.getViewedProds.length})",
              ),
            ),
            body: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: viewedProdProvider.getViewedProds.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 280,
              ),
              itemBuilder: (context, index) {
                return ProductWidget(
                  productId: viewedProdProvider.getViewedProds.values
                      .toList()[index]
                      .productId,
                );
              },
            ),
          );
  }
}
