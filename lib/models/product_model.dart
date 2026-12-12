import 'package:flutter/material.dart';

class ProductModel with ChangeNotifier {
  final String productId,
      productTitle,
      productPrice,
      productCategory,
      productMaterial,
      productDescription,
      productImage,
      productQuantity;
  DateTime? createdAt;
  ProductModel({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productCategory,
    required this.productMaterial,
    required this.productDescription,
    required this.productImage,
    required this.productQuantity,
    this.createdAt,
  });
}
