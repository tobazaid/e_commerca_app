
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_section_title.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';

class CheckoutPaymentSection extends StatelessWidget {
  final String paymentMethod;
  final ValueChanged<String?> onChanged;

  const CheckoutPaymentSection({
    super.key,
    required this.paymentMethod,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckoutSectionTitle(
          title: 'Payment Method',
        ),

        const SizedBox(height: 10),

        Card(
          color: colors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: colors.outlineVariant,
            ),
          ),
          child: Column(
            children: [
              RadioListTile<String>(
                value: 'Cash on Delivery',
                groupValue: paymentMethod,
                activeColor: AppColor.mainColor,
                onChanged: onChanged,
                title: Text(
                  'Cash on Delivery',
                  style: TextStyle(
                    color: colors.onSurface,
                  ),
                ),
                secondary: const Icon(
                  Icons.money,
                  color: AppColor.mainColor,
                ),
              ),

              Divider(
                height: 1,
                color: colors.outlineVariant,
              ),

              RadioListTile<String>(
                value: 'Credit/Debit Card',
                groupValue: paymentMethod,
                activeColor: AppColor.mainColor,
                onChanged: onChanged,
                title: Text(
                  'Credit / Debit Card',
                  style: TextStyle(
                    color: colors.onSurface,
                  ),
                ),
                secondary: const Icon(
                  Icons.credit_card,
                  color: AppColor.mainColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
