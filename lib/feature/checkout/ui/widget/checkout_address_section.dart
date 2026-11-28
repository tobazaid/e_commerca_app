
import 'package:e_commerce_app/feature/checkout/ui/widget/checkout_section_title.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';
import 'package:e_commerce_app/feature/addresses/ui/model/address_model.dart';

class CheckoutAddressSection extends StatelessWidget {
  final List<AddressModel> addresses;
  final String? selectedAddressId;
  final bool isLoading;
  final String? error;

  final ValueChanged<String?> onSelectAddress;
  final VoidCallback onManageAddresses;
  final VoidCallback onRetry;

  const CheckoutAddressSection({
    super.key,
    required this.addresses,
    required this.selectedAddressId,
    required this.isLoading,
    required this.error,
    required this.onSelectAddress,
    required this.onManageAddresses,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckoutSectionTitle(
          title: 'Delivery Address',
        ),

        const SizedBox(height: 10),

        if (isLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          )
        else if (error != null)
          Column(
            children: [
              Text(
                'Failed to load addresses',
                style: TextStyle(color: colors.error),
              ),
              TextButton(
                onPressed: onRetry,
                child: const Text('Try Again'),
              ),
            ],
          )
        else if (addresses.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colors.outlineVariant,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.location_off_outlined,
                  size: 35,
                ),
                const SizedBox(height: 8),
                const Text('No saved addresses'),
                TextButton(
                  onPressed: onManageAddresses,
                  child: const Text('Add an Address'),
                ),
              ],
            ),
          )
        else
          ...addresses.map((address) {
            return Card(
              color: colors.surface,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: selectedAddressId == address.id
                      ? AppColor.mainColor
                      : colors.outlineVariant,
                ),
              ),
              child: RadioListTile<String>(
                value: address.id,
                groupValue: selectedAddressId,
                activeColor: AppColor.mainColor,
                onChanged: onSelectAddress,
                title: Text(
                  address.fullName,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${address.phone}\n'
                  '${address.city}, ${address.street}\n'
                  'Building ${address.building}, '
                  'Apartment ${address.apartment}',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                secondary: const Icon(
                  Icons.location_on_outlined,
                  color: AppColor.mainColor,
                ),
              ),
            );
          }),

        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onManageAddresses,
            icon: const Icon(
              Icons.edit_location_alt_outlined,
            ),
            label: const Text('Manage Addresses'),
          ),
        ),
      ],
    );
  }
}
