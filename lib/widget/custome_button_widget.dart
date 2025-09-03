import 'dart:developer';
import 'dart:ffi';

import 'package:flutter/material.dart';

class CustomeInkWellButton extends StatelessWidget {
  const CustomeInkWellButton({
    super.key,
    this.btnHeight,
    this.btnWidth,
    required this.title,
    this.bgColor,
    this.titleColor,
    this.fontSize,
    this.fontWeight,
    this.onTap, this.borderRadius,
  });

  final double? btnHeight;
  final double? btnWidth;
  final String title;
  final Color? bgColor;
  final Color? titleColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? borderRadius;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: btnHeight ?? MediaQuery.of(context).size.height,
          width: btnWidth ?? MediaQuery.of(context).size.width,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor ?? Colors.black87.withOpacity(0.8),
            borderRadius: BorderRadius.circular(borderRadius ?? 20),
            boxShadow:[
              BoxShadow(
                offset: Offset(2,2),
                blurRadius: 10,
                color:Colors.black87.withOpacity(0.3),
              )
            ]
          ),
          child: Text(
            title,
            style: TextStyle(
              color: titleColor ?? Colors.white,
              fontSize: fontSize ?? 20,
              fontWeight: fontWeight ?? FontWeight.w600,
            ),
          )
        ),
      ),
    );
  }
}
