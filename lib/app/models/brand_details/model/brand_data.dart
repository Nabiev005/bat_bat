import 'package:flutter/material.dart';

class BrandData {
  final String name;
  final String logoPath;
  final double rating;
  final int reviewsCount;
  final List<ProductData> products;

  const BrandData({
    required this.name,
    required this.logoPath,
    required this.rating,
    required this.reviewsCount,
    required this.products,
  });
}

class ProductData {
  final String brandName;
  final String title;
  final String imagePath;
  final List<Color> colors;
  final String material;
  final bool isOnSale;

  const ProductData({
    required this.brandName,
    required this.title,
    required this.imagePath,
    required this.colors,
    required this.material,
    required this.isOnSale,
  });
}
