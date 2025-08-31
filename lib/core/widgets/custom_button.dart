import 'package:flutter/material.dart';

import '../theme/color_pallete.dart';
class CustomButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Widget? child;
  const CustomButton({super.key, this.onTap, this.backgroundColor, required this.child, });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor ?? ColorPallete.primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: ColorPallete.primaryColor,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: theme.textTheme.bodyLarge,
      ),
      child: child,

    );
  }
}
