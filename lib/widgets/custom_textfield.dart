import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/responsive.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String hint;
  final IconData prefixIcon;

  final bool isPassword;
  final TextInputType keyboardType;
  final int maxLines;
  final bool readOnly;
  final bool enabled;
  final Widget? suffix;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.controller,
    required this.hint,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.readOnly = false,
    this.enabled = true,
    this.suffix,
    this.onTap,
    this.onChanged,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {

  bool obscure = true;

  @override
  Widget build(BuildContext context) {

    final r = Responsive(context);

    return SizedBox(

      height: widget.maxLines == 1
          ? r.hp(7)
          : null,

      child: TextFormField(

        controller: widget.controller,

        keyboardType: widget.keyboardType,

        maxLines:
            widget.isPassword ? 1 : widget.maxLines,

        obscureText:
            widget.isPassword ? obscure : false,

        readOnly: widget.readOnly,

        enabled: widget.enabled,

        validator: widget.validator,

        onTap: widget.onTap,

        onChanged: widget.onChanged,

        style: TextStyle(

          fontSize: r.wp(4),

          color: Colors.black87,

        ),

        decoration: InputDecoration(

          hintText: widget.hint,

          hintStyle: TextStyle(

            fontSize: r.wp(4),

            color: Colors.grey.shade600,

          ),

          prefixIcon: Icon(

            widget.prefixIcon,

            color: AppColors.primary,

            size: r.wp(6),

          ),

          suffixIcon: widget.isPassword

              ? IconButton(

                  icon: Icon(

                    obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,

                    color: AppColors.primary,

                    size: r.wp(6),

                  ),

                  onPressed: () {

                    setState(() {

                      obscure = !obscure;

                    });

                  },

                )

              : widget.suffix,

          filled: true,

          fillColor: AppColors.textField,

          contentPadding: EdgeInsets.symmetric(

            horizontal: r.wp(3),

            vertical: r.hp(1.8),

          ),

          enabledBorder: OutlineInputBorder(

            borderRadius:

                BorderRadius.circular(r.wp(4)),

            borderSide: const BorderSide(

              color: AppColors.border,

            ),

          ),

          focusedBorder: OutlineInputBorder(

            borderRadius:

                BorderRadius.circular(r.wp(4)),

            borderSide: const BorderSide(

              color: AppColors.primary,

              width: 2,

            ),

          ),

          errorBorder: OutlineInputBorder(

            borderRadius:

                BorderRadius.circular(r.wp(4)),

            borderSide: const BorderSide(

              color: Colors.red,

            ),

          ),

          focusedErrorBorder: OutlineInputBorder(

            borderRadius:

                BorderRadius.circular(r.wp(4)),

            borderSide: const BorderSide(

              color: Colors.red,

              width: 2,

            ),

          ),

        ),

      ),

    );

  }
}