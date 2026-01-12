import "package:flutter/material.dart";

import "package:bat_bat/app/data/mock_products.dart";
import "package:bat_bat/app/models/brand_details/model/brand_data.dart";

class ProductsPage extends StatefulWidget {
  final String? title;
  final List<ProductData>? products;
  final String? initialBrand;
  final bool? initialSaleOnly;

  const ProductsPage({
    super.key,
    this.title,
    this.products,
    this.initialBrand,
    this.initialSaleOnly,
  });

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late List<ProductData> _sourceProducts;
  String _query = "";
  String _selectedBrand = "Все";
  bool _saleOnly = false;

  @override
  void initState() {
    super.initState();
    _sourceProducts = widget.products ?? allProducts;
    _selectedBrand = widget.initialBrand ?? "Все";
    _saleOnly = widget.initialSaleOnly ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final brands = {
      "Все",
      ..._sourceProducts.map((product) => product.brandName),
    }.toList();
    final filteredProducts = _sourceProducts.where((product) {
      final matchesQuery =
          _query.isEmpty ||
          product.title.toLowerCase().contains(_query.toLowerCase());
      final matchesBrand =
          _selectedBrand == "Все" || product.brandName == _selectedBrand;
      final matchesSale = !_saleOnly || product.isOnSale;
      return matchesQuery && matchesBrand && matchesSale;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? "Товары"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: "Поиск товара",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: brands.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final brand = brands[index];
                            final isSelected = brand == _selectedBrand;
                            return ChoiceChip(
                              label: Text(brand),
                              selected: isSelected,
                              selectedColor: const Color(0xffFD5759),
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                              onSelected: (_) {
                                setState(() {
                                  _selectedBrand = brand;
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text("Скидки"),
                      selected: _saleOnly,
                      selectedColor: const Color(0xffFD5759),
                      labelStyle: TextStyle(
                        color: _saleOnly ? Colors.white : Colors.black,
                      ),
                      onSelected: (value) {
                        setState(() {
                          _saleOnly = value;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child:
                filteredProducts.isEmpty
                    ? const Center(child: Text("Товары не найдены"))
                    : GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.62,
                          ),
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return _ProductCard(product: product);
                      },
                    ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductData product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.network(
                    product.imagePath,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
                if (product.isOnSale)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffFD5759),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "SALE",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  product.brandName,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 4,
                  children: product.colors
                      .map(
                        (color) => Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
