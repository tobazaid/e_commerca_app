
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final String userName;
  final String userEmail;
  final bool isDark;

  const ProfileHeader({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark
        ? Colors.white
        : const Color(0xFF003B73);

    return Column(
      children: [
        const SizedBox(height: 15),

        CircleAvatar(
          radius: 55,
          backgroundColor: isDark
              ? Colors.grey.shade800
              : Colors.grey.shade200,
          child: const Icon(
            Icons.person,
            size: 65,
            color: Color(0xFF003B73),
          ),
        ),

        const SizedBox(height: 15),

        Text(
          userName,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          userEmail,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
