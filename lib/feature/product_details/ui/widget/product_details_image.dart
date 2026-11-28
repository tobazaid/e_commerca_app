import 'package:flutter/material.dart';

class ProductDetailsImage extends StatelessWidget {
  final String imageUrl;

  const ProductDetailsImage({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Image.network(
        imageUrl,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.broken_image,
            size: 60,
            color: colors.onSurfaceVariant,
          );
        },
      ),
    );
  }
}