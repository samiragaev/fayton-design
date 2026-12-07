import 'package:fayton_design/presentation/ui/OTP/view/otp_page.dart';
import 'package:fayton_design/presentation/ui/home/view/home_page.dart';
import 'package:fayton_design/presentation/ui/login/view/login_page.dart';
import 'package:flutter/material.dart';

abstract final class AppRoutes {
  static const String login = '/login';
  static const String otpPage = '/otpPage';
  static const String home = '/home';
}

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.login => _page(const LoginPage(), settings),
      AppRoutes.otpPage => _page( OtpPage(phone: settings.arguments as String? ??'',), settings),
      AppRoutes.home => _page(
        HomePage(fullName: settings.arguments as String? ?? ''),
        settings,
      ),
      _ => _page(const LoginPage(), settings),
    };
  }

  static MaterialPageRoute<T> _page<T>(Widget page, RouteSettings settings) {
    return MaterialPageRoute<T>(builder: (_) => page, settings: settings);
  }
}
