
import 'package:e_commerce_app/feature/addresses/ui/widget/address_save_button.dart';
import 'package:e_commerce_app/feature/addresses/ui/widget/address_section.dart';
import 'package:e_commerce_app/feature/addresses/ui/widget/address_text_field.dart';
import 'package:e_commerce_app/feature/addresses/ui/widget/default_address_checkbox.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce_app/core/utils/app_color.dart';

import 'package:e_commerce_app/feature/addresses/ui/data/address_service.dart';
import 'package:e_commerce_app/feature/addresses/ui/model/address_model.dart';


class AddAddressScreen extends StatefulWidget {
  final AddressModel? address;

  const AddAddressScreen({
    super.key,
    this.address,
  });

  @override
  State<AddAddressScreen> createState() =>
      _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final AddressesService addressesService = AddressesService();

  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController cityController;
  late final TextEditingController streetController;
  late final TextEditingController buildingController;
  late final TextEditingController apartmentController;

  bool isDefault = false;
  bool isLoading = false;

  bool get isEditing => widget.address != null;

  @override
  void initState() {
    super.initState();

    final address = widget.address;

    nameController = TextEditingController(
      text: address?.fullName ?? '',
    );

    phoneController = TextEditingController(
      text: address?.phone ?? '',
    );

    cityController = TextEditingController(
      text: address?.city ?? '',
    );

    streetController = TextEditingController(
      text: address?.street ?? '',
    );

    buildingController = TextEditingController(
      text: address?.building ?? '',
    );

    apartmentController = TextEditingController(
      text: address?.apartment ?? '',
    );

    isDefault = address?.isDefault ?? false;
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    cityController.dispose();
    streetController.dispose();
    buildingController.dispose();
    apartmentController.dispose();

    super.dispose();
  }

  Future<void> saveAddress() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    final address = AddressModel(
      id: widget.address?.id ?? '',
      fullName: nameController.text.trim(),
      phone: phoneController.text.trim(),
      city: cityController.text.trim(),
      street: streetController.text.trim(),
      building: buildingController.text.trim(),
      apartment: apartmentController.text.trim(),
      isDefault: isDefault,
    );

    try {
      if (isEditing) {
        await addressesService.updateAddress(address);
      } else {
        await addressesService.addAddress(address);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing
                ? 'Address updated successfully'
                : 'Address added successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Address' : 'Add Address',
        ),
        backgroundColor: AppColor.mainColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AddressSectionTitle(),

              const SizedBox(height: 20),

              AddressTextField(
                label: 'Full Name',
                controller: nameController,
                icon: Icons.person_outline,
              ),

              AddressTextField(
                label: 'Phone Number',
                controller: phoneController,
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),

              AddressTextField(
                label: 'City',
                controller: cityController,
                icon: Icons.location_city_outlined,
              ),

              AddressTextField(
                label: 'Street',
                controller: streetController,
                icon: Icons.streetview,
              ),

              AddressTextField(
                label: 'Building Number',
                controller: buildingController,
                icon: Icons.business_outlined,
              ),

              AddressTextField(
                label: 'Apartment Number',
                controller: apartmentController,
                icon: Icons.home_outlined,
              ),

              DefaultAddressCheckbox(
                value: isDefault,
                onChanged: (value) {
                  setState(() {
                    isDefault = value ?? false;
                  });
                },
              ),

              const SizedBox(height: 25),

              AddressSaveButton(
                isLoading: isLoading,
                isEditing: isEditing,
                onPressed: saveAddress,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
