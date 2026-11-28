
import 'package:e_commerce_app/feature/categories/ui/widget/categories_empty_widget.dart';
import 'package:e_commerce_app/feature/categories/ui/widget/category_card.dart';
import 'package:e_commerce_app/feature/categories/ui/widget/category_search_field.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/feature/categories/ui/category_products_screen.dart';

import 'package:e_commerce_app/feature/home/ui/data/products_api_service.dart';
import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';


class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<ProductsModel>> productsFuture;

  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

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

  void clearSearch() {
    searchController.clear();

    setState(() {
      searchText = '';
    });
  }

  void retryLoading() {
    setState(() {
      productsFuture = ProductsApiService().getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          'Categories',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: colors.onSurface,
        elevation: 0,
      ),

      body: FutureBuilder<List<ProductsModel>>(
        future: productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Failed to load categories',
                    style: TextStyle(
                      color: colors.onSurface,
                    ),
                  ),

                  TextButton(
                    onPressed: retryLoading,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }

          final products = snapshot.data ?? [];

          // Get unique categories
          final Map<String, ProductsModel> categoriesMap = {};

          for (final product in products) {
            categoriesMap.putIfAbsent(
              product.category,
              () => product,
            );
          }

          final categories = categoriesMap.entries.where((entry) {
            return entry.key
                .toLowerCase()
                .contains(searchText.toLowerCase());
          }).toList();

          return Column(
            children: [
              CategorySearchField(
                controller: searchController,
                searchText: searchText,
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                onClear: clearSearch,
              ),

              Expanded(
                child: categories.isEmpty
                    ? const CategoriesEmptyWidget()
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        itemCount: categories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.95,
                        ),
                        itemBuilder: (context, index) {
                          final category = categories[index];

                          final categoryName = category.key;

                          final categoryProducts = products
                              .where(
                                (product) =>
                                    product.category == categoryName,
                              )
                              .toList();

                          return CategoryCard(
                            categoryName: categoryName,
                            imageUrl: category.value.thumbnail,
                            productsCount: categoryProducts.length,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CategoryProductsScreen(
                                    categoryName: categoryName,
                                    products: categoryProducts,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
