
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_address_section.dart';
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_bottom_bar.dart';
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_order_summary.dart';
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_payment_section.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';

import 'package:e_commerce_app/feature/cart/ui/controller/cart_controller.dart';

import 'package:e_commerce_app/feature/addresses/ui/data/address_service.dart';
import 'package:e_commerce_app/feature/addresses/ui/model/address_model.dart';
import 'package:e_commerce_app/feature/addresses/ui/address_screen.dart';

import 'package:e_commerce_app/feature/orders/ui/data/orders_service.dart';
import 'package:e_commerce_app/feature/orders/ui/model/order_model.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final AddressesService addressesService = AddressesService();
  final OrdersService ordersService = OrdersService();

  List<AddressModel> addresses = [];

  String? selectedAddressId;

  String paymentMethod = 'Cash on Delivery';

  bool isLoadingAddresses = true;
  bool isCheckingOut = false;

  String? addressError;

  @override
  void initState() {
    super.initState();
    loadAddresses();
  }

  Future<void> loadAddresses() async {
    try {
      final result = await addressesService.getAddresses();

      if (!mounted) return;

      setState(() {
        addresses = result;

        if (addresses.isNotEmpty) {
          final defaultAddress = addresses.where(
            (address) => address.isDefault,
          );

          selectedAddressId = defaultAddress.isNotEmpty
              ? defaultAddress.first.id
              : addresses.first.id;
        } else {
          selectedAddressId = null;
        }

        isLoadingAddresses = false;
        addressError = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingAddresses = false;
        addressError = e.toString();
      });
    }
  }

  String get selectedAddressText {
    final address = addresses.firstWhere(
      (address) => address.id == selectedAddressId,
    );

    return '${address.fullName}, '
        '${address.phone}, '
        '${address.city}, '
        '${address.street}, '
        'Building ${address.building}, '
        'Apartment ${address.apartment}';
  }

  Future<void> openAddresses() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddressScreen(),
      ),
    );

    if (!mounted) return;

    setState(() {
      isLoadingAddresses = true;
    });

    await loadAddresses();
  }

  Future<void> confirmOrder() async {
    final cart = CartController.instance;

    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your cart is empty'),
        ),
      );
      return;
    }

    if (selectedAddressId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a delivery address'),
        ),
      );
      return;
    }

    if (isCheckingOut) return;

    setState(() {
      isCheckingOut = true;
    });

    try {
      final orderId = DateTime.now()
          .microsecondsSinceEpoch
          .toString();

      final products = cart.items.map((item) {
        return {
          'productId': item.product.id,
          'title': item.product.title,
          'thumbnail': item.product.thumbnail,
          'price': item.product.price,
          'quantity': item.quantity,
          'subtotal': item.product.price * item.quantity,
        };
      }).toList();

      final order = OrderModel(
        id: orderId,
        products: products,
        totalPrice: cart.totalPrice,
        createdAt: DateTime.now(),
        shippingAddress: selectedAddressText,
        paymentMethod: paymentMethod,
      );

      await ordersService.saveOrder(order);

      cart.clearCart();

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            icon: const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 55,
            ),
            title: const Text('Order Confirmed'),
            content: const Text(
              'Your order has been placed successfully!',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Continue'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Order failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isCheckingOut = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColor.mainColor,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CheckoutAddressSection(
                  addresses: addresses,
                  selectedAddressId: selectedAddressId,
                  isLoading: isLoadingAddresses,
                  error: addressError,
                  onSelectAddress: (value) {
                    setState(() {
                      selectedAddressId = value;
                    });
                  },
                  onManageAddresses: openAddresses,
                  onRetry: () {
                    setState(() {
                      isLoadingAddresses = true;
                    });
                    loadAddresses();
                  },
                ),

                const SizedBox(height: 20),

                CheckoutPaymentSection(
                  paymentMethod: paymentMethod,
                  onChanged: (value) {
                    if (value == null) return;

                    setState(() {
                      paymentMethod = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                CheckoutOrderSummary(
                  items: cart.items,
                ),
              ],
            ),
          ),

          CheckoutBottomBar(
            totalPrice: cart.totalPrice,
            isLoading: isCheckingOut,
            isEnabled: !isCheckingOut &&
                !isLoadingAddresses &&
                addressError == null &&
                addresses.isNotEmpty &&
                selectedAddressId != null &&
                cart.items.isNotEmpty,
            onConfirm: confirmOrder,
          ),
        ],
      ),
    );
  }
}
