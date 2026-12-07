import 'package:fayton_design/data/endpoint/base/api_routes.dart';
import 'package:fayton_design/data/endpoint/base/endpoint.dart';
import 'package:fayton_design/data/model/auth/login_model.dart';

class LoginEndpoint extends Endpoint<LoginModel> {
  LoginEndpoint(this.input);

  final LoginInput input;

  @override
  String get route => ApiRoutes.login;

  @override
  HttpMethod get method => HttpMethod.post;

  @override
  Map<String, dynamic> get body => input.toJson();

  @override
  bool get requiresAuth => false;

  @override
  LoginModel parse(dynamic json) =>
      LoginModel.fromJson(json as Map<String, dynamic>);
}

class LoginInput {
  const LoginInput({required this.phoneNumber, required this.password});

  final String phoneNumber;
  final String password;

  Map<String, dynamic> toJson() => {
    'phoneNumber': phoneNumber,
    'password': password,
    'source': 'USER',
  };
}
