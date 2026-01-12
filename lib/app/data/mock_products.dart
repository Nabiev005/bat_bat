import "package:flutter/material.dart";

import "package:bat_bat/app/models/brand_details/model/brand_data.dart";

const List<ProductData> allProducts = [
  ProductData(
    brandName: "Nike",
    title: "Air Max 90",
    imagePath:
        "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.black, Colors.white, Colors.grey],
    material: "кожа",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Nike",
    title: "Court Vision",
    imagePath:
        "https://images.unsplash.com/photo-1528701800489-20be3c6a7f7e?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.red, Colors.black, Colors.blue],
    material: "хлопок",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Nike",
    title: "Tech Fleece",
    imagePath:
        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.brown, Colors.black, Colors.orange],
    material: "шерсть",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Nike",
    title: "Run Club Tee",
    imagePath:
        "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.green, Colors.black, Colors.white],
    material: "лен",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Zara",
    title: "Льняной жакет",
    imagePath:
        "https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.black, Colors.white, Colors.grey],
    material: "лен",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Zara",
    title: "Платье миди",
    imagePath:
        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.red, Colors.black, Colors.blue],
    material: "шелк",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Zara",
    title: "Трикотажный топ",
    imagePath:
        "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.brown, Colors.black, Colors.orange],
    material: "шерсть",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Zara",
    title: "Базовая рубашка",
    imagePath:
        "https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.green, Colors.black, Colors.white],
    material: "хлопок",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Vans",
    title: "Old Skool",
    imagePath:
        "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.black, Colors.white, Colors.grey],
    material: "кожа",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Vans",
    title: "Sk8-Hi",
    imagePath:
        "https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.red, Colors.black, Colors.blue],
    material: "хлопок",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Vans",
    title: "Authentic",
    imagePath:
        "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.brown, Colors.black, Colors.orange],
    material: "лен",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Vans",
    title: "Slip-On",
    imagePath:
        "https://images.unsplash.com/photo-1511556820780-d912e42b4980?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.green, Colors.black, Colors.white],
    material: "кожа",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Bershka",
    title: "Джинсовая куртка",
    imagePath:
        "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.black, Colors.white, Colors.grey],
    material: "хлопок",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Bershka",
    title: "Укороченный топ",
    imagePath:
        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.red, Colors.black, Colors.blue],
    material: "лен",
    isOnSale: false,
  ),
  ProductData(
    brandName: "Bershka",
    title: "Юбка плиссе",
    imagePath:
        "https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.brown, Colors.black, Colors.orange],
    material: "шелк",
    isOnSale: true,
  ),
  ProductData(
    brandName: "Bershka",
    title: "Базовый свитер",
    imagePath:
        "https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80",
    colors: [Colors.green, Colors.black, Colors.white],
    material: "шерсть",
    isOnSale: false,
  ),
];

List<ProductData> productsForBrand(String brandName) {
  return allProducts
      .where((product) => product.brandName == brandName)
      .toList();
}
