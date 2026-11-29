import 'package:e_commerce_app/feature/profile/ui/widget/edit_profile_dialog.dart';
import 'package:e_commerce_app/feature/profile/ui/widget/logout_dialog.dart';
import 'package:e_commerce_app/feature/profile/ui/widget/profile_header.dart';
import 'package:e_commerce_app/feature/profile/ui/widget/profile_menu_item.dart';
import 'package:e_commerce_app/feature/profile/ui/widget/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/auth/login/ui/login_screen.dart';
import 'package:e_commerce_app/feature/order/ui/order_screen.dart';
import 'package:e_commerce_app/feature/addresses/ui/address_screen.dart';


class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final FirebaseAuth auth = FirebaseAuth.instance;

  User? get currentUser => auth.currentUser;

  String updatedName = '';

  @override
  void initState() {
    super.initState();
    updatedName = currentUser?.displayName ?? '';
  }

  // Edit Profile
  Future<void> editProfile() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) {
        return EditProfileDialog(
          initialName: updatedName.isNotEmpty
              ? updatedName
              : currentUser?.displayName ?? '',
        );
      },
    );

    if (!mounted || name == null || name.trim().isEmpty) {
      return;
    }

    try {
      await currentUser?.updateDisplayName(name.trim());

      if (!mounted) return;

      setState(() {
        updatedName = name.trim();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update profile: ${e.message}'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
    }
  }

  // Open Orders
  void openOrders() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const OrderScreen(),
      ),
    );
  }

  // Open Addresses
  void openAddresses() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const AddressScreen(),
      ),
    );
  }

  // Open Settings
  void openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          isDarkMode: widget.isDarkMode,
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
    );
  }

  // Logout
  Future<void> logout() async {
    try {
      await auth.signOut();

      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(
        context,
        LoginScreen.routeName,
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: $e'),
        ),
      );
    }
  }

  // Logout Confirmation
  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return LogoutDialog(
          onLogout: logout,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = currentUser;
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final userName = updatedName.isNotEmpty
        ? updatedName
        : 'User Name';

    final userEmail = user?.email ?? 'No email found';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'My Profile',
          style: TextStyle(
            color: isDark
                ? Colors.white
                : const Color(0xFF003B73),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ProfileHeader(
              userName: userName,
              userEmail: userEmail,
              isDark: isDark,
            ),

            const SizedBox(height: 15),

            OutlinedButton.icon(
              onPressed: editProfile,
              icon: const Icon(
                Icons.edit,
                size: 18,
              ),
              label: const Text('Edit Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColor.mainColor,
                side: BorderSide(
                  color: AppColor.mainColor,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 30),

            ProfileMenuItem(
              icon: Icons.shopping_bag_outlined,
              title: 'My Orders',
              onTap: openOrders,
            ),

            ProfileMenuItem(
              icon: Icons.location_on_outlined,
              title: 'My Addresses',
              onTap: openAddresses,
            ),

            ProfileMenuItem(
              icon: Icons.payment_outlined,
              title: 'Payment Methods',
              onTap: () {},
            ),

            ProfileMenuItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: openSettings,
            ),

            ProfileMenuItem(
              icon: Icons.help_outline,
              title: 'Help Center',
              onTap: () {},
            ),

            const SizedBox(height: 15),

            ProfileMenuItem(
              icon: Icons.logout,
              title: 'Logout',
              iconColor: Colors.red,
              titleColor: Colors.red,
              showArrow: false,
              onTap: showLogoutDialog,
            ),
          ],
        ),
      ),
    );
  }
}