import 'package:flutter/material.dart';

class UrlInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isRequired;
  final String? Function(String?)? validator;

  const UrlInputField({
    super.key,
    required this.label,
    required this.controller,
    this.isRequired = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.url,
      decoration: InputDecoration(
        labelText: label + (isRequired ? ' *' : ''),
        hintText: 'https://example.com',
        prefixIcon: const Icon(Icons.link, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
      ),
      validator: validator ?? (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return '$label is required';
        }
        if (value != null && value.isNotEmpty) {
          final urlRegex = RegExp(r'^https?://');
          if (!urlRegex.hasMatch(value)) {
            return 'Please enter a valid URL';
          }
        }
        return null;
      },
    );
  }
}
