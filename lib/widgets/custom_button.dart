import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  final double? width;
  final double? height;

  final Color? backgroundColor;
  final Color? textColor;

  final double? fontSize;

  final IconData? icon;

  final bool isLoading;

  final BorderRadius? borderRadius;

  final double elevation;

  final EdgeInsetsGeometry? padding;

  final bool enabled;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.icon,
    this.isLoading = false,
    this.borderRadius,
    this.elevation = 3,
    this.padding,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? r.hp(6.8),
      child: ElevatedButton(
        onPressed: (enabled && !isLoading) ? onPressed : null,

        style: ElevatedButton.styleFrom(
          backgroundColor:
              backgroundColor ?? AppColors.primary,

          disabledBackgroundColor:
              Colors.grey.shade400,

          elevation: elevation,

          padding: padding,

          shape: RoundedRectangleBorder(
            borderRadius:
                borderRadius ??
                BorderRadius.circular(r.wp(4)),
          ),
        ),

        child: isLoading
            ? SizedBox(
                width: r.wp(6),
                height: r.wp(6),
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [

                  if (icon != null) ...[
                    Icon(
                      icon,
                      color: textColor ?? Colors.white,
                      size: r.wp(5),
                    ),

                    SizedBox(width: r.wp(2)),
                  ],

                  Flexible(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize:
                            fontSize ?? r.wp(4.3),
                        fontWeight: FontWeight.bold,
                        color:
                            textColor ?? Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}