import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  Function()? onPressed;
  Widget? child;
  Color? foregroundColor;
  Color? backgroundColor;
  OutlinedBorder? shape;
  Size? fixedSize;
  double? elevation;
  Size? minimumSize;
  CustomElevatedButton(
      {super.key,
      this.elevation,
      this.onPressed,
      required this.child,
      this.foregroundColor,
      this.shape,
      this.fixedSize,
      this.minimumSize,
      this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: minimumSize ,
              elevation: elevation,
              foregroundColor: foregroundColor,
              backgroundColor: backgroundColor,
              shape: shape,
              fixedSize: fixedSize,
              
              ),
            
          onPressed: onPressed,
          child: child),
    );
  }
}