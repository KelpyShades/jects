import 'package:flutter/material.dart';
import 'package:jects/core/theme.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.prefixIcon,
    required this.validator,
    required this.controller,
    this.borderColor,
    this.height,
    this.fillColor,
    this.filled,
    this.isPassword = true,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.isObscured = true,
  });
  final String labelText;
  final IconData prefixIcon;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final Color? borderColor;
  final double? height;
  final Color? fillColor;
  final bool? filled;
  final bool isPassword;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool isObscured;
  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  ValueNotifier<bool> isObscure = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isObscure,
      builder: (context, value, child) {
        return SizedBox(
          height: widget.height ?? 70,
          child: TextFormField(
            controller: widget.controller,
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            keyboardType: widget.isPassword
                ? TextInputType.visiblePassword
                : TextInputType.text,
            style: TextStyle(fontSize: 14),
            maxLines: widget.maxLines ?? 1,
            minLines: widget.minLines ?? 1,
            maxLength: widget.maxLength,
            decoration: InputDecoration(
              isDense: true,
              filled: widget.filled ?? true,
              fillColor: widget.fillColor ?? AppColors.white,
              contentPadding: EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 10,
              ),
              prefixIcon: widget.isPassword
                  ? Icon(widget.prefixIcon, size: 18)
                  : null,
              labelText: widget.labelText,
              labelStyle: TextStyle(fontSize: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.black,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.black,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.black),
                borderRadius: BorderRadius.circular(14),
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      constraints: BoxConstraints(maxHeight: 36, maxWidth: 36),
                      padding: EdgeInsets.zero,
                      onPressed: () => isObscure.value = !isObscure.value,
                      icon: Icon(
                        value ? Icons.visibility_off : Icons.visibility,
                        size: 18,
                      ),
                    )
                  : null,
            ),
            validator: widget.validator,
            obscureText: widget.isObscured ? isObscure.value : false,
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        );
      },
    );
  }
}
