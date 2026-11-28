
import 'package:e_commerce_app/feature/cart/ui/widget/cart_empty_widget.dart';
import 'package:e_commerce_app/feature/cart/ui/widget/cart_item_card.dart';
import 'package:e_commerce_app/feature/cart/ui/widget/cart_summary_widget.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';

import 'package:e_commerce_app/feature/cart/ui/controller/cart_controller.dart';
import 'package:e_commerce_app/feature/checkout/ui/checkout_screen.dart';


class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  Future<void> openCheckout() async {
    final cart = CartController.instance;

    if (cart.items.isEmpty) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CheckoutScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: AppColor.mainColor,
        foregroundColor: Colors.white,
      ),

      body: AnimatedBuilder(
        animation: CartController.instance,
        builder: (context, child) {
          final cart = CartController.instance;

          if (cart.items.isEmpty) {
            return const CartEmptyWidget();
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cart.items.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = cart.items[index];

                    return CartItemCard(
                      item: item,
                    );
                  },
                ),
              ),

              CartSummaryWidget(
                totalPrice: cart.totalPrice,
                onCheckout: openCheckout,
              ),
            ],
          );
        },
      ),
    );
  }
}
