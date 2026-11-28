import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/core/utils/app_text_style.dart';

class HomeSectionTitle extends StatelessWidget {
  final String title;

  const HomeSectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyle.style18500White.copyWith(
            color: AppColor.mainColor,
          ),
        ),
        Text(
          "view all",
          style: AppTextStyle.style18400White.copyWith(
            color: AppColor.mainColor,
          ),
        ),
      ],
    );
  }
}