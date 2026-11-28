import 'package:e_commerce_app/feature/home/ui/home_tab.dart';
import 'package:e_commerce_app/feature/home/ui/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';

class HomeProductsSection extends StatelessWidget {
  final Future<List<ProductsModel>> productsFuture;
  final String searchQuery;
  final VoidCallback onRetry;
  final ValueChanged<ProductsModel> onProductTap;
  final ValueChanged<ProductsModel> onAddToCart;

  const HomeProductsSection({
    super.key,
    required this.productsFuture,
    required this.searchQuery,
    required this.onRetry,
    required this.onProductTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return FutureBuilder<List<ProductsModel>>(
      future: productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 40,
                ),
                const SizedBox(height: 8),
                Text(
                  "Something went wrong!",
                  style: TextStyle(color: colors.onSurface),
                ),
                TextButton(
                  onPressed: onRetry,
                  child: const Text("Try Again"),
                ),
              ],
            ),
          );
        }

        final products = snapshot.data ?? [];

        final filteredProducts = searchQuery.trim().isEmpty
            ? products
            : products.where((product) {
                return product.title.toLowerCase().contains(
                      searchQuery.trim().toLowerCase(),
                    );
              }).toList();

        if (filteredProducts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 55,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "No products found",
                    style: TextStyle(
                      fontSize: 16,
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filteredProducts.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
            childAspectRatio: 0.55,
          ),
          itemBuilder: (context, index) {
            final product = filteredProducts[index];

            return ProductCard(
              product: product,
              onTap: () => onProductTap(product),
              onAddToCart: () => onAddToCart(product),
            );
          },
        );
      },
    );
  }
}