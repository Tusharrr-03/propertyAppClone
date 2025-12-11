import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final Widget? prefix;
  final String? Function(String?)? onChanged;
  final int? maxLines;

  const CustomTextFormField({
    super.key,
    required this.controller,
    this.hintText = "",
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
    this.prefix,
    this.onChanged,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: primaryColor,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      maxLines: maxLines,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: BorderSide(color: greyColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: BorderSide(color: primaryColor),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: greyColor, fontSize: 14),
        prefixIcon: prefix,
      ),
    );
  }
}
