import 'package:flutter/material.dart';

class TextAreaField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isRequired;
  final String? Function(String?)? validator;
  final int maxLines;

  const TextAreaField({
    super.key,
    required this.label,
    required this.controller,
    this.isRequired = false,
    this.validator,
    this.maxLines = 4,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label + (isRequired ? ' *' : ''),
        hintText: 'Enter text',
        alignLabelWithHint: true,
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
