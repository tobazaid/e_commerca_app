import 'package:e_commerce_app/feature/product_details/ui/widget/product_add_to_cart_button.dart';
import 'package:e_commerce_app/feature/product_details/ui/widget/product_description_section.dart';
import 'package:e_commerce_app/feature/product_details/ui/widget/product_details_image.dart';
import 'package:e_commerce_app/feature/product_details/ui/widget/product_details_info.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/feature/home/ui/models/products_model.dart';
import 'package:e_commerce_app/feature/cart/ui/controller/cart_controller.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductsModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        title: Text(
          'Product Details',
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(
          color: colors.onSurface,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ProductDetailsImage(
              imageUrl: product.thumbnail,
            ),

            const SizedBox(height: 24),

            // Product Information
            ProductDetailsInfo(
              product: product,
            ),

            const SizedBox(height: 24),

            // Description
            ProductDescriptionSection(
              description: product.description,
            ),

            const SizedBox(height: 30),

            // Add To Cart
            ProductAddToCartButton(
              onPressed: () {
                CartController.instance.addProduct(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Product added to cart'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}