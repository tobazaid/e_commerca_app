import 'package:flutter/material.dart';
import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';

class HomeCategoriesSection extends StatelessWidget {
  final Future<List<ProductsModel>> productsFuture;

  const HomeCategoriesSection({
    super.key,
    required this.productsFuture,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return FutureBuilder<List<ProductsModel>>(
      future: productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 120,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Text(
            "Failed to load categories",
            style: TextStyle(color: colors.onSurface),
          );
        }

        final categoryProducts = <String, ProductsModel>{};

        for (final product in snapshot.data ?? []) {
          categoryProducts.putIfAbsent(
            product.category,
            () => product,
          );
        }

        final categories = categoryProducts.entries.take(4).toList();

        return SizedBox(
          height: 120,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.8,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return Column(
                children: [
                  Expanded(
                    child: ClipOval(
                      child: Container(
                        width: double.infinity,
                        color: colors.surfaceContainerHighest,
                        child: Image.network(
                          category.value.thumbnail,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.image_not_supported_outlined,
                              color: colors.onSurfaceVariant,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.key,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: colors.onSurface,
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}