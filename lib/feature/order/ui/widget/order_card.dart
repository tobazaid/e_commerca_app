import 'package:e_commerce_app/feature/order/ui/widget/order_info_row.dart';
import 'package:e_commerce_app/feature/order/ui/widget/order_product_item.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/orders/ui/model/order_model.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final String formattedDate;

  const OrderCard({
    super.key,
    required this.order,
    required this.formattedDate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              Text(
                order.status,
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            'Order ID: ${order.id}',
            style: TextStyle(
              fontSize: 11,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Date: $formattedDate',
            style: TextStyle(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 12),

          OrderInfoRow(
            icon: Icons.location_on_outlined,
            title: 'Shipping Address',
            value: order.shippingAddress ?? 'Not available',
          ),

          const SizedBox(height: 10),

          OrderInfoRow(
            icon: Icons.payment,
            title: 'Payment Method',
            value: order.paymentMethod ?? 'Not available',
          ),

          Divider(
            height: 24,
            color: colors.outlineVariant,
          ),

          ...order.products.map(
            (product) => OrderProductItem(
              product: product,
            ),
          ),

          Divider(
            height: 20,
            color: colors.outlineVariant,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              Text(
                '${order.totalPrice.toStringAsFixed(2)} EGP',
                style: const TextStyle(
                  fontSize: 18,
                  color: AppColor.mainColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}