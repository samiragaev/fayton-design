import 'package:fayton_design/data/endpoint/auth/login_endpoint.dart';
import 'package:fayton_design/presentation/core/constants/app_constants.dart';
import 'package:fayton_design/presentation/shared/utils/validators.dart';
import 'package:flutter/widgets.dart';

class LoginProvider extends ChangeNotifier {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();

  String _phone = '';
  String _password = '';

  String? _phoneError;
  String? _passwordError;

  bool _isPasswordVisible = false;

  TextEditingController get phoneController => _phoneController;
  TextEditingController get passwordController => _passwordController;
  FocusNode get passwordFocus => _passwordFocus;

  String? get phoneError => _phoneError;
  String? get passwordError => _passwordError;
  bool get isPasswordVisible => _isPasswordVisible;

  LoginInput get input => LoginInput(
    phoneNumber: '${AppConstants.countryCode}$_phone',
    password: _password,
  );

  bool get isFormValid =>
      _phone.length == AppConstants.phoneLength &&
      _password.isNotEmpty &&
      _phoneError == null &&
      _passwordError == null;

  void updatePhone(String value) {
    _phone = Validators.digitsOnly(value);
    _phoneError = Validators.phone(value);

    if (_phone.length == AppConstants.phoneLength) {
      _passwordFocus.requestFocus();
    }
    notifyListeners();
  }

  void updatePassword(String value) {
    _password = value;
    _passwordError = Validators.password(value);
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }
}
