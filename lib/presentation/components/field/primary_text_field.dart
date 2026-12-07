import 'package:fayton_design/presentation/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PrimaryTextField extends StatelessWidget {
  const PrimaryTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.prefixText,
    this.error,
    this.suffix,
    this.onTapSuffix,
    this.onTextChanged,
    this.onSubmit,
    this.keyboardType,
    this.inputAction = TextInputAction.next,
    this.inputFormatters,
    this.isObscure = false,
    this.isEditable = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final String? prefixText;
  final String? error;
  final Widget? suffix;
  final VoidCallback? onTapSuffix;
  final ValueChanged<String>? onTextChanged;
  final ValueChanged<String>? onSubmit;
  final TextInputType? keyboardType;
  final TextInputAction inputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool isObscure;
  final bool isEditable;

  @override
  Widget build(BuildContext context) {
    final hasError = error != null;
    final color = hasError ? AppColors.error : AppColors.black;

    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: isEditable,
      obscureText: isObscure,
      onChanged: onTextChanged,
      onSubmitted: onSubmit,
      keyboardType: keyboardType,
      textInputAction: inputAction,
      inputFormatters: inputFormatters,
      style: TextStyle(fontSize: 16, color: color),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: hasError
            ? AppColors.error.withValues(alpha: 0.08)
            : AppColors.inputFill,
        contentPadding: const EdgeInsets.all(16),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 16,
          color: hasError ? AppColors.error : AppColors.hint,
        ),
        errorText: error,
        errorMaxLines: 2,
        prefixIcon: prefixText == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(left: 16, right: 4),
                child: Text(
                  prefixText!,
                  style: TextStyle(
                    fontSize: 16,
                    color: hasError ? AppColors.error : AppColors.hint,
                  ),
                ),
              ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffix == null
            ? null
            : GestureDetector(
                onTap: onTapSuffix,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: suffix,
                ),
              ),
        suffixIconConstraints: const BoxConstraints(),
        border: _border(),
        enabledBorder: _border(),
        disabledBorder: _border(),
        focusedBorder: _border(AppColors.link),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error),
      ),
    );
  }

  OutlineInputBorder _border([Color color = Colors.transparent]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color),
    );
  }
}
