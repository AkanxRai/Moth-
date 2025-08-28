import 'package:flutter/material.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';

class CustomFormContainer extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscure;

  const CustomFormContainer({
    super.key,
    required this.labelText,
    required this.hintText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        CustomTextFormField(
          controller: controller,
          keyboardType: keyboardType,
          hintText: hintText,
          obscureText: obscure,
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
