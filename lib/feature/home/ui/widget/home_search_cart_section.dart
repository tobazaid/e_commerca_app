import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/custom_cart_icon.dart';
import 'package:e_commerce_app/core/utils/custom_text_form_field.dart';

class HomeSearchCartSection extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final int cartCount;
  final VoidCallback onCartTap;

  const HomeSearchCartSection({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.cartCount,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextFormField(
            controller: controller,
            hintText: "what do you search for?",
            prefixIcon: Icons.search,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(width: 12),
        CustomCartIcon(
          count: cartCount,
          onTap: onCartTap,
        ),
      ],
    );
  }
}