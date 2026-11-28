
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_section_title.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/cart/ui/model/cart_item_model.dart';

class CheckoutOrderSummary extends StatelessWidget {
  final List<CartItemModel> items;

  const CheckoutOrderSummary({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckoutSectionTitle(
          title: 'Order Summary',
        ),

        const SizedBox(height: 10),

        ...items.map((item) {
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.product.thumbnail,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) {
                  return const SizedBox(
                    width: 50,
                    height: 50,
                    child: Icon(
                      Icons.image_not_supported,
                    ),
                  );
                },
              ),
            ),
            title: Text(
              item.product.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colors.onSurface,
              ),
            ),
            subtitle: Text(
              'Quantity: ${item.quantity}',
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
            ),
            trailing: Text(
              '${(item.product.price * item.quantity).toStringAsFixed(2)} EGP',
              style: const TextStyle(
                color: AppColor.mainColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }),
      ],
    );
  }
}
