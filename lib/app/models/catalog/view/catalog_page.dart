import "package:flutter/material.dart";

import "package:bat_bat/app/data/mock_products.dart";
import "package:bat_bat/app/models/brand_details/model/brand_data.dart";
import "package:bat_bat/app/models/products/view/products_page.dart";

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = _buildCatalogSections();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Каталог"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: sections.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final section = sections[index];
          return ExpansionTile(
            title: Text(
              section.title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            children: section.items.map((item) {
              return ListTile(
                title: Text(item.title),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductsPage(
                        title: item.title,
                        products: item.products,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _CatalogSection {
  final String title;
  final List<_CatalogItem> items;

  const _CatalogSection({required this.title, required this.items});
}

class _CatalogItem {
  final String title;
  final List<ProductData> products;

  const _CatalogItem({required this.title, required this.products});
}

List<_CatalogSection> _buildCatalogSections() {
  return [
    _CatalogSection(
      title: "Одежда",
      items: [
        _CatalogItem(
          title: "Жакеты",
          products: _byKeyword("жакет"),
        ),
        _CatalogItem(
          title: "Платья",
          products: _byKeyword("платье"),
        ),
        _CatalogItem(
          title: "Топы",
          products: _byKeyword("топ"),
        ),
        _CatalogItem(
          title: "Свитеры",
          products: _byKeyword("свитер"),
        ),
      ],
    ),
    _CatalogSection(
      title: "Обувь",
      items: [
        _CatalogItem(
          title: "Кроссовки",
          products: _byBrand("Nike"),
        ),
        _CatalogItem(
          title: "Кеды",
          products: _byBrand("Vans"),
        ),
      ],
    ),
    _CatalogSection(
      title: "Бренды",
      items: [
        _CatalogItem(
          title: "Zara",
          products: _byBrand("Zara"),
        ),
        _CatalogItem(
          title: "Bershka",
          products: _byBrand("Bershka"),
        ),
      ],
    ),
  ];
}

List<ProductData> _byBrand(String brandName) {
  return allProducts
      .where((product) => product.brandName == brandName)
      .toList();
}

List<ProductData> _byKeyword(String keyword) {
  return allProducts
      .where(
        (product) => product.title.toLowerCase().contains(keyword),
      )
      .toList();
}
