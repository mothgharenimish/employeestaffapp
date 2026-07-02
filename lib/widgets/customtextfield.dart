import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String labelText;
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.readOnly = false,
    this.onTap,
    this.suffixIcon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,

      keyboardType: keyboardType,

      decoration: InputDecoration(
        labelText: labelText,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        suffixIcon: suffixIcon,
      ),
    );
  }
}