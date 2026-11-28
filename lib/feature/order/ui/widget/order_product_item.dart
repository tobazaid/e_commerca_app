import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';

class OrderProductItem extends StatelessWidget {
  final Map<String, dynamic> product;

  const OrderProductItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final title = product['title']?.toString() ?? 'Product';
    final image = product['thumbnail']?.toString() ?? '';

    final price = (product['price'] as num?)?.toDouble() ?? 0;

    final quantity = (product['quantity'] as num?)?.toInt() ?? 1;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              image,
              width: 65,
              height: 65,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 65,
                  height: 65,
                  color: colors.surfaceContainerHighest,
                  child: Icon(
                    Icons.image_not_supported,
                    color: colors.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Quantity: $quantity',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${(price * quantity).toStringAsFixed(2)} EGP',
            style: const TextStyle(
              color: AppColor.mainColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}