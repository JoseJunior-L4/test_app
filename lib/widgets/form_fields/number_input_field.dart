import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumberInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isRequired;
  final String? Function(String?)? validator;
  final bool allowDecimals;

  const NumberInputField({
    super.key,
    required this.label,
    required this.controller,
    this.isRequired = false,
    this.validator,
    this.allowDecimals = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: allowDecimals),
      inputFormatters: [
        if (!allowDecimals) FilteringTextInputFormatter.digitsOnly
        else FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
      decoration: InputDecoration(
        labelText: label + (isRequired ? ' *' : ''),
        hintText: 'Enter number',
        prefixIcon: const Icon(Icons.numbers, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
      ),
      validator: validator ?? (isRequired
          ? (value) {
              if (value == null || value.isEmpty) {
                return '$label is required';
              }
              return null;
            }
          : null),
    );
  }
}
