import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/shipping_address.dart';

class ShippingAddressView extends StatefulWidget {
  const ShippingAddressView({super.key});

  @override
  State<ShippingAddressView> createState() => _ShippingAddressViewState();
}

class _ShippingAddressViewState extends State<ShippingAddressView> {
  final ShippingAddressController _controller = ShippingAddressController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => _controller.goBack(context),
        ),
        title: const Text(
          'Add Shipping Address',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _controller.formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==================== Email ====================
              _buildLabel('Email Address *'),
              _buildTextField(
                controller: _controller.emailController,
                hint: 'example@email.com',
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Required';
                  if (!v.contains('@')) return 'Invalid email';
                  return null;
                },
              ),

              // ==================== Set as Default ====================
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Set as default',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  const SizedBox(width: 6),
                  StatefulBuilder(
                    builder: (_, setLocal) => Checkbox(
                      value: _controller.setAsDefault,
                      activeColor: AppColors.primarycolor,
                      onChanged: (v) {
                        setLocal(() =>
                            _controller.onDefaultToggled(v ?? false));
                      },
                    ),
                  ),
                ],
              ),

              // ==================== First & Last Name ====================
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('First Name *'),
                        _buildTextField(
                          controller: _controller.firstNameController,
                          hint: 'Sara',
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Last Name *'),
                        _buildTextField(
                          controller: _controller.lastNameController,
                          hint: 'Ahmed',
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ==================== State ====================
              _buildLabel('State/Province *'),
              StatefulBuilder(
                builder: (_, setLocal) => _buildDropdown(
                  hint: 'Select State',
                  value: _controller.selectedState,
                  items: _controller.states,
                  onChanged: (v) {
                    setLocal(() => _controller.onStateChanged(v));
                    setState(() {});
                  },
                ),
              ),

              const SizedBox(height: 12),

              // ==================== City & Neighborhood ====================
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('City *'),
                        StatefulBuilder(
                          builder: (_, setLocal) => _buildDropdown(
                            hint: 'Select City',
                            value: _controller.selectedCity,
                            items: _controller.cities,
                            onChanged: (v) {
                              setLocal(() => _controller.onCityChanged(v));
                              setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Neighborhood *'),
                        StatefulBuilder(
                          builder: (_, setLocal) => _buildDropdown(
                            hint: 'Select District',
                            value: _controller.selectedNeighborhood,
                            items: _controller.neighborhoods,
                            onChanged: (v) {
                              setLocal(() =>
                                  _controller.onNeighborhoodChanged(v));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ==================== Street Address ====================
              _buildLabel('Street Address *'),
              _buildTextField(
                controller: _controller.streetController,
                hint: '',
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'A detailed street address helps us find you faster',
                  style: TextStyle(
                      fontSize: 11, color: Colors.grey.shade500),
                ),
              ),

              const SizedBox(height: 12),

              // ==================== Building ====================
              _buildLabel('Building Name/Number'),
              _buildTextField(
                controller: _controller.buildingController,
                hint: '',
              ),

              const SizedBox(height: 12),

              // ==================== Phone ====================
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Code *'),
                      StatefulBuilder(
                        builder: (_, setLocal) => Container(
                          width: 90,
                          height: 52,
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _controller.selectedPhoneCode,
                              isExpanded: true,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8),
                              items: _controller.phoneCodes
                                  .map((e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e,
                                            style: const TextStyle(
                                                fontSize: 14)),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                                setLocal(() =>
                                    _controller.onPhoneCodeChanged(v));
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('Phone Number *'),
                        _buildTextField(
                          controller: _controller.phoneController,
                          hint: '0XXXXXXXXXX',
                          keyboardType: TextInputType.phone,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ==================== Save Button ====================
              SizedBox(
  width: double.infinity,
  height: 52,
  child: ElevatedButton(
    onPressed: () async {
      final isValid = _controller.formKey.currentState?.validate() ?? false;

      if (!isValid) return;

      await _controller.saveAddress(context);

      GoRouter.of(context).pushNamed(
        AppRoutes.orderConfirmation,
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primarycolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
    child: const Text(
      'Save',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  ),
),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== Helper Widgets ====================

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.primarycolor),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          hint: Text(
            hint,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          ),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e, style: const TextStyle(fontSize: 14)),
                  ))
              .toList(),
          onChanged: onChanged,
          icon: const Icon(Icons.keyboard_arrow_down),
        ),
      ),
    );
  }
}