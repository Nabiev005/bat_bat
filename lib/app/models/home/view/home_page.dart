import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import "package:bat_bat/app/data/mock_products.dart";
import 'package:bat_bat/app/models/brand_details/model/brand_data.dart';
import 'package:bat_bat/app/models/brand_details/view/brand_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _current = 0;
  int _currentTab = 0;

  final List<List<String>> _tabImagePaths = [
    [
      'assets/images/image1.png',
      'assets/images/image2.png',
      'assets/images/image3.png',
      'assets/images/image4.png',
    ],
    [
      'assets/images/image2.png',
      'assets/images/image3.png',
      'assets/images/image4.png',
      'assets/images/image1.png',
    ],
    [
      'assets/images/image3.png',
      'assets/images/image4.png',
      'assets/images/image1.png',
      'assets/images/image2.png',
    ],
  ];

  final List<BrandData> _brands = [
    BrandData(
      name: "Nike",
      logoPath: "assets/logo/nike_logo.png",
      rating: 4.0,
      reviewsCount: 98000,
      products: productsForBrand("Nike"),
    ),
    BrandData(
      name: "Zara",
      logoPath: "assets/logo/zara_logo.png",
      rating: 4.5,
      reviewsCount: 120000,
      products: productsForBrand("Zara"),
    ),
    BrandData(
      name: "Vans",
      logoPath: "assets/logo/vans_logo.png",
      rating: 4.0,
      reviewsCount: 76000,
      products: productsForBrand("Vans"),
    ),
    BrandData(
      name: "Bershka",
      logoPath: "assets/logo/bershka_logo.png",
      rating: 4.5,
      reviewsCount: 84000,
      products: productsForBrand("Bershka"),
    ),
  ];

  void _openBrand(BrandData brand) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BrandDetailsPage(brand: brand)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              /// Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Image.asset('assets/images/batbat.png', height: 26),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),

              /// TabBar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: TabBar(
                  indicatorColor: Colors.red,
                  indicatorWeight: 3,
                  labelColor: Colors.red,
                  unselectedLabelColor: Colors.grey,
                  onTap: (index) {
                    setState(() {
                      _currentTab = index;
                      _current = 0;
                    });
                  },
                  tabs: [
                    Tab(text: "Женщинам"),
                    Tab(text: "Мужчинам"),
                    Tab(text: "Детям"),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// Carousel Slider
              CarouselSlider(
                key: ValueKey(_currentTab),
                items:
                    _tabImagePaths[_currentTab].map((path) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          path,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      );
                    }).toList(),
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _current = index;
                    });
                  },
                ),
              ),

              const SizedBox(height: 16),

              /// Content
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// “Что у нас нового?”
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Что у нас нового?",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Row(
                          children: const [
                            Text(
                              "Смотреть все",
                              style: TextStyle(color: Colors.red, fontSize: 14),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    /// Чиптер
                    SizedBox(
                      height: 100,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          SizedBox(width: 8),
                          _CircleChip(label: "Распродажа", isSale: true),
                          _CircleChip(
                            label: "Для вас",
                            imagePath: "assets/images/image1.png",
                          ),
                          _CircleChip(
                            label: "Зима 2021",
                            imagePath: "assets/images/image2.png",
                          ),
                          _CircleChip(
                            label: "Обувь",
                            imagePath: "assets/images/image3.png",
                          ),
                          _CircleChip(
                            label: "Платья",
                            imagePath: "assets/images/image4.png",
                          ),
                          SizedBox(width: 8),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// Brands Title
                    const Text(
                      "Список наших брендов",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    /// Brands – Column менен, ар бир Rowдо 2ден карточка
                    Column(
                      children: List.generate((_brands.length / 2).ceil(), (
                        rowIndex,
                      ) {
                        final leftIndex = rowIndex * 2;
                        final rightIndex = leftIndex + 1;
                        final leftBrand = _brands[leftIndex];
                        final rightBrand =
                            rightIndex < _brands.length
                                ? _brands[rightIndex]
                                : null;
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom:
                                rowIndex == (_brands.length / 2).ceil() - 1
                                    ? 0
                                    : 16,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: BrandCard(
                                  logoPath: leftBrand.logoPath,
                                  rating: leftBrand.rating,
                                  onTap: () => _openBrand(leftBrand),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child:
                                    rightBrand == null
                                        ? const SizedBox.shrink()
                                        : BrandCard(
                                          logoPath: rightBrand.logoPath,
                                          rating: rightBrand.rating,
                                          onTap: () => _openBrand(rightBrand),
                                        ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Чип (тегерек сүрөт)
class _CircleChip extends StatelessWidget {
  final String label;
  final String? imagePath;
  final bool isSale;

  const _CircleChip({
    Key? key,
    required this.label,
    this.imagePath,
    this.isSale = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double size = 64;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red, width: 3),
              color: Colors.white,
            ),
            child:
                isSale
                    ? const Center(
                      child: Text(
                        '%',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    )
                    : ClipOval(
                      child: Image.asset(
                        imagePath!,
                        fit: BoxFit.cover,
                        width: size,
                        height: size,
                      ),
                    ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: size + 10,
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

/// Бренд карточкасы (лого + рейтинг)
class BrandCard extends StatelessWidget {
  final String logoPath;
  final double rating;
  final VoidCallback? onTap;

  const BrandCard({
    super.key,
    required this.logoPath,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          height: 150,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: Image.asset(logoPath, fit: BoxFit.contain)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Icon(
                    index < rating.floor() ? Icons.star : Icons.star_border,
                    color: Colors.red,
                    size: 18,
                  );
                }),
              ),
              Text(
                "${rating.toStringAsFixed(1)}/5",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
