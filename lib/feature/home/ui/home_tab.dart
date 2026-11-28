import 'package:e_commerce_app/feature/home/ui/widget/home_categories_section.dart';
import 'package:e_commerce_app/feature/home/ui/widget/home_products_section.dart';
import 'package:e_commerce_app/feature/home/ui/widget/home_search_cart_section.dart';
import 'package:e_commerce_app/feature/home/ui/widget/home_section_title.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/feature/home/ui/data/products_api_service.dart';
import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';
import 'package:e_commerce_app/feature/home/ui/profile/ui/widget/home_banner.dart';

import 'package:e_commerce_app/feature/product_details/ui/product_details_screen.dart';
import 'package:e_commerce_app/feature/cart/ui/controller/cart_controller.dart';
import 'package:e_commerce_app/feature/cart/ui/cart_screen.dart';


class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late Future<List<ProductsModel>> productsFuture;

  final TextEditingController searchController =
      TextEditingController();

  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    productsFuture = ProductsApiService().getProducts();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Search and Cart
            AnimatedBuilder(
              animation: CartController.instance,
              builder: (context, child) {
                return HomeSearchCartSection(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  cartCount: CartController.instance.totalCount,
                  onCartTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CartScreen(),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 16),

            // Banner
            const HomeBanner(),

            const SizedBox(height: 24),

            // Categories Title
            const HomeSectionTitle(title: "Categories"),

            const SizedBox(height: 16),

            // Categories
            HomeCategoriesSection(
              productsFuture: productsFuture,
            ),

            const SizedBox(height: 24),

            // Products Title
            HomeSectionTitle(
              title: searchQuery.isEmpty
                  ? "Products"
                  : "Search Results",
            ),

            const SizedBox(height: 16),

            // Products
            HomeProductsSection(
              productsFuture: productsFuture,
              searchQuery: searchQuery,
              onRetry: () {
                setState(() {
                  productsFuture = ProductsApiService().getProducts();
                });
              },
              onProductTap: (product) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProductDetailsScreen(product: product),
                  ),
                );
              },
              onAddToCart: (product) {
                CartController.instance.addProduct(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Product added to cart'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}