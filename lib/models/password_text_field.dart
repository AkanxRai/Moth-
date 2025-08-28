import 'package:flutter/material.dart';

class CustomPasswordFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const CustomPasswordFormField({
    super.key,
    this.hintText = ' Enter Password',
    this.controller,
    this.keyboardType = TextInputType.visiblePassword,
  });

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    final pattern = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$';
    final regExp = RegExp(pattern);

    if (!regExp.hasMatch(value)) {
      return 'Password must be at least 8 characters and include an uppercase letter, lowercase letter, number, and special character';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: hintText,
        hintStyle: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: const Color.fromRGBO(108, 108, 112, 1)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 225, 225, 225),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 225, 225, 225),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      validator: _validatePassword,
    );
  }
}
