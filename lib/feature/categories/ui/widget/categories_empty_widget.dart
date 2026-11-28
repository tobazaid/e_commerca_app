
import 'package:flutter/material.dart';

class CategoriesEmptyWidget extends StatelessWidget {
  const CategoriesEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No categories found',
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
