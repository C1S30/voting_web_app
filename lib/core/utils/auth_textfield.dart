import 'package:flutter/material.dart';

class AuthTextfield extends StatelessWidget {
  final bool obscureText;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Function(String value)? onChanged;
  final void Function()? onSuffixTap;
  final String? Function(String?)? validator;

  const AuthTextfield({
    super.key,
    this.obscureText = false,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onSuffixTap,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      obscuringCharacter: "*",
      onChanged: onChanged,
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 21),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white12,
        prefixIcon: Icon(prefixIcon, color: Colors.deepOrange),
        suffixIcon: suffixIcon != null
            ? MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: onSuffixTap,
                  child: Icon(suffixIcon, color: Colors.deepOrange, size: 20),
                ),
              )
            : null,
        errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 16),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: .5, color: Colors.transparent),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: .5, color: Colors.transparent),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: .5, color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: .5, color: Colors.redAccent),
        ),
      ),
    );
  }
}
