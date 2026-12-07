import 'package:fayton_design/presentation/core/constants/app_constants.dart';
import 'package:fayton_design/presentation/core/constants/app_strings.dart';

abstract final class Validators {
  static String digitsOnly(String value) => value.replaceAll(RegExp(r'\D'), '');

  static String? phone(String? value) {
    final digits = digitsOnly(value ?? '');
    if (digits.isEmpty) return AppStrings.phoneRequired;
    if (digits.length != AppConstants.phoneLength) {
      return AppStrings.phoneInvalid;
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired;
    return null;
  }
}
