import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';

class FavoriteProductCard extends StatelessWidget {
  final String title;
  final String thumbnail;
  final double price;
  final VoidCallback onAddToCart;
  final VoidCallback onRemove;

  const FavoriteProductCard({
    super.key,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.onAddToCart,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              thumbnail,
              width: 85,
              height: 85,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  width: 85,
                  height: 85,
                  child: Icon(
                    Icons.image_not_supported,
                    color: colors.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // Product Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '${price.toStringAsFixed(2)} EGP',
                  style: const TextStyle(
                    color: AppColor.mainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                // Add To Cart Button
                SizedBox(
                  height: 34,
                  child: ElevatedButton.icon(
                    onPressed: onAddToCart,
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 16,
                    ),
                    label: const Text(
                      'Add to Cart',
                      style: TextStyle(fontSize: 11),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.mainColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Remove From Favorites
          IconButton(
            onPressed: onRemove,
            icon: const Icon(
              Icons.favorite,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}