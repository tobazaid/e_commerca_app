import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';

class ProductDetailsInfo extends StatelessWidget {
  final ProductsModel product;

  const ProductDetailsInfo({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product Name
        Text(
          product.title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),

        const SizedBox(height: 12),

        // Rating
        Row(
          children: [
            const Icon(
              Icons.star,
              color: Colors.amber,
            ),
            const SizedBox(width: 5),
            Text(
              product.rating.toString(),
              style: TextStyle(
                fontSize: 16,
                color: colors.onSurface,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Price
        Text(
          '${product.price.toStringAsFixed(2)} EGP',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColor.mainColor,
          ),
        ),

        const SizedBox(height: 16),

        // Discount
        Text(
          '${product.discountPercentage.toStringAsFixed(0)}% OFF',
          style: const TextStyle(
            color: Colors.green,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}