import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:mobilnenakit/consts/app_constants.dart';
import 'package:mobilnenakit/models/product_model.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';

class EditOrUploadProductScreen extends StatefulWidget {
  static const routeName = '/EditOrUploadProductScreen';
  const EditOrUploadProductScreen({super.key, this.productModel});
  final ProductModel? productModel;
  @override
  State<EditOrUploadProductScreen> createState() =>
      _EditOrUploadProductScreenState();
}

class _EditOrUploadProductScreenState extends State<EditOrUploadProductScreen> {
  final _formKey = GlobalKey<FormState>();
  // Naziv polja -> kontroler (Cena i Količina su brojevi).
  late final Map<String, TextEditingController> _controllers;
  String? _categoryValue;

  @override
  void initState() {
    final p = widget.productModel;
    _controllers = {
      "Naziv": TextEditingController(text: p?.productTitle),
      "Cena": TextEditingController(text: p?.productPrice),
      "Količina": TextEditingController(text: p?.productQuantity),
      "Materijal": TextEditingController(text: p?.productMaterial),
      "Opis": TextEditingController(text: p?.productDescription),
      "Link slike": TextEditingController(text: p?.productImage),
    };
    _categoryValue = p?.productCategory;
    super.initState();
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _saveProduct(ProductsProvider productsProvider) {
    if (!_formKey.currentState!.validate()) return;
    final product = ProductModel(
      productId: widget.productModel?.productId ?? const Uuid().v4(),
      productTitle: _controllers["Naziv"]!.text.trim(),
      productPrice: _controllers["Cena"]!.text.trim(),
      productCategory: _categoryValue!,
      productMaterial: _controllers["Materijal"]!.text.trim(),
      productDescription: _controllers["Opis"]!.text.trim(),
      productImage: _controllers["Link slike"]!.text.trim(),
      productQuantity: _controllers["Količina"]!.text.trim(),
    );
    widget.productModel == null
        ? productsProvider.addProduct(product)
        : productsProvider.updateProduct(product);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final isEditing = widget.productModel != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Izmena proizvoda" : "Novi proizvod"),
        actions: [
          if (isEditing)
            IconButton(
              onPressed: () async {
                bool deleted = false;
                await MyAppFunctions.showErrorOrWarningDialog(
                  context: context,
                  subtitle: "Obrisati ovaj proizvod?",
                  isError: false,
                  fct: () {
                    productsProvider.deleteProduct(
                      widget.productModel!.productId,
                    );
                    deleted = true;
                  },
                );
                if (deleted && context.mounted) Navigator.pop(context);
              },
              icon: const Icon(Icons.delete_forever_rounded),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            DropdownButtonFormField<String>(
              initialValue: _categoryValue,
              hint: const Text("Kategorija"),
              items: AppConstants.categoriesList
                  .map(
                    (c) => DropdownMenuItem(value: c.name, child: Text(c.name)),
                  )
                  .toList(),
              onChanged: (value) => _categoryValue = value,
              validator: (value) =>
                  value == null ? "Izaberite kategoriju" : null,
            ),
            for (var entry in _controllers.entries)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: TextFormField(
                  controller: entry.value,
                  decoration: InputDecoration(labelText: entry.key),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Popunite polje";
                    }
                    final isNumber =
                        entry.key == "Cena" || entry.key == "Količina";
                    if (isNumber && double.tryParse(value.trim()) == null) {
                      return "Unesite broj";
                    }
                    return null;
                  },
                ),
              ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.save_outlined),
              label: Text(isEditing ? "Sačuvaj izmene" : "Dodaj proizvod"),
              onPressed: () => _saveProduct(productsProvider),
            ),
          ],
        ),
      ),
    );
  }
}
