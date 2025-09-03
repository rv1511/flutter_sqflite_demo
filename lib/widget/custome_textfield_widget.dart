import 'package:flutter/material.dart';

class CustomeTextField extends StatelessWidget {
  const CustomeTextField(
      {super.key,
      this.maxLine =1,
      this.maxLength,
       this.isObscureText =false,
      this.readOnly,
      this.labelText,
      this.labelTextFontSize,
      this.valueTextFontSize,
      this.hintText,
      this.tStyle,
      this.controller,
      this.decoration,
      this.keyboard,
      this.suffixIcon,
      this.prefixIcon,
      this.textBg,
      this.textColor,
      this.labelColor,
      this.validator,});

  final int maxLine;
  final int? maxLength;
  final bool isObscureText;
  final bool? readOnly;
  final String? labelText;
  final double? labelTextFontSize;
  final double? valueTextFontSize;
  final String? hintText;
  final TextStyle? tStyle;
  final TextEditingController? controller;
  final InputDecoration? decoration;
  final TextInputType? keyboard;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? textBg;
  final Color? textColor;
  final Color? labelColor;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.width * 0.13,
      decoration: const BoxDecoration(
        // borderRadius: BorderRadius.circular(10),
        // color: textBg ?? Colors.black38,
      ),
      child: TextFormField(
        obscureText: isObscureText,
        validator: validator,
        keyboardType: keyboard,
        style: TextStyle(
          color: textColor ?? Colors.black,
          fontSize: valueTextFontSize ?? 15,
        ),
        decoration: InputDecoration(
          
          counterText: "",
          enabled: readOnly ?? true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          border: InputBorder.none,
          
          labelText: labelText,
          hintText: hintText,
          hintStyle: TextStyle(color: labelColor ?? Colors.black),
          filled: true,
          labelStyle: TextStyle(
            fontSize: labelTextFontSize ?? 18,
            color: labelColor ?? Colors.black,
          ),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
        ),
        controller: controller,
        maxLines: maxLine,
        maxLength: maxLength,
      ),
    );
  }
}
