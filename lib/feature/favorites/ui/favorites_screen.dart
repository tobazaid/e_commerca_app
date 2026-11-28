import 'package:e_commerce_app/feature/favorites/ui/widget/favorite_product_card.dart';
import 'package:e_commerce_app/feature/favorites/ui/widget/favorites_empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/feature/home/ui/controller/favorites_controller.dart';
import 'package:e_commerce_app/feature/cart/ui/controller/cart_controller.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Favorites'),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: FavoritesController.instance,
        builder: (context, child) {
          final favorites = FavoritesController.instance.items;

          if (favorites.isEmpty) {
            return const FavoritesEmptyWidget();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final product = favorites[index];

              return FavoriteProductCard(
                title: product.title,
                thumbnail: product.thumbnail,
                price: product.price,
                onAddToCart: () {
                  CartController.instance.addProduct(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Product added to cart'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                onRemove: () {
                  FavoritesController.instance.toggleFavorite(product);
                },
              );
            },
          );
        },
      ),
    );
  }
}