import 'package:e_commerce_app/feature/order/ui/widget/order_card.dart';
import 'package:e_commerce_app/feature/order/ui/widget/order_empty_widget.dart';
import 'package:e_commerce_app/feature/order/ui/widget/order_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/orders/ui/data/orders_service.dart';
import 'package:e_commerce_app/feature/orders/ui/model/order_model.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final OrdersService ordersService = OrdersService();

  late Future<List<OrderModel>> ordersFuture;

  @override
  void initState() {
    super.initState();
    ordersFuture = ordersService.getOrders();
  }

  String formatDate(DateTime date) {
    final localDate = date.toLocal();

    return '${localDate.day}/${localDate.month}/${localDate.year}';
  }

  void retryLoading() {
    setState(() {
      ordersFuture = ordersService.getOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: AppColor.mainColor,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<OrderModel>>(
        future: ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return OrderErrorWidget(
              error: snapshot.error.toString(),
              onRetry: retryLoading,
            );
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return const OrderEmptyWidget();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final order = orders[index];

              return OrderCard(
                order: order,
                formattedDate: formatDate(order.createdAt),
              );
            },
          );
        },
      ),
    );
  }
}