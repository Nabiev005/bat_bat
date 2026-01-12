import "package:bat_bat/app/models/cart/view/cart_page.dart";
import "package:bat_bat/app/models/catalog/view/catalog_page.dart";
import "package:bat_bat/app/models/home/view/home_page.dart";
import "package:bat_bat/app/models/products/view/products_page.dart";
import "package:bat_bat/app/models/profile/view/profile_page.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart";

class MinimalExample extends StatelessWidget {
  const MinimalExample({super.key});

  List<PersistentTabConfig> _tabs() => [
    PersistentTabConfig(
      screen: HomePage(),
      item: ItemConfig(
        icon: const Icon(Icons.home),
        title: "Главная",
        activeForegroundColor: Color(0xffFD5759),
      ),
    ),
    PersistentTabConfig(
      screen: const ProductsPage(),
      item: ItemConfig(
        icon: const Icon(Icons.storefront),
        title: "Товары",
        activeForegroundColor: Color(0xffFD5759),
      ),
    ),
    PersistentTabConfig(
      screen: const CartPage(),
      item: ItemConfig(
        icon: const Icon(Icons.shopping_cart),
        title: "Корзина",
        activeForegroundColor: Color(0xffFD5759),
      ),
    ),
    PersistentTabConfig(
      screen: const CatalogPage(),
      item: ItemConfig(
        icon: const Icon(Icons.category),
        title: "Каталог",
        activeForegroundColor: Color(0xffFD5759),
      ),
    ),
    PersistentTabConfig(
      screen: const ProfilePage(),
      item: ItemConfig(
        icon: const Icon(Icons.person),
        title: "Профиль",
        activeForegroundColor: Color(0xffFD5759),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) => PersistentTabView(
    tabs: _tabs(),
    navBarBuilder:
        (navBarConfig) => Style1BottomNavBar(navBarConfig: navBarConfig),
  );
} 
