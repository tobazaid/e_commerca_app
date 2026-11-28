
import 'package:flutter/material.dart';

class AddressSectionTitle extends StatelessWidget {
  const AddressSectionTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Address Information',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
