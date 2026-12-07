import 'package:fayton_design/data/endpoint/auth/login_endpoint.dart';
import 'package:fayton_design/data/model/auth/login_model.dart';
import 'package:fayton_design/data/service/api/api_service.dart';
import 'package:fayton_design/data/service/storage/token_storage.dart';

abstract interface class AuthRepository {
  Future<LoginModel> login(LoginInput input);
}

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._apiService, this._tokenStorage);

  final ApiService _apiService;
  final TokenStorage _tokenStorage;

  @override
  Future<LoginModel> login(LoginInput input) async {
    final model = await _apiService.task(LoginEndpoint(input));
    await _tokenStorage.saveTokens(
      accessToken: model.accessToken,
      refreshToken: model.refreshToken,
    );
    return model;
  }
}
