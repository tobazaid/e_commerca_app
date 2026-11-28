
import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';

class DefaultAddressCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const DefaultAddressCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      value: value,
      activeColor: AppColor.mainColor,
      title: Text(
        'Set as default address',
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: colors.onSurface,
        ),
      ),
      onChanged: onChanged,
    );
  }
}
