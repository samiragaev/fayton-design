import 'package:fayton_design/data/endpoint/auth/login_endpoint.dart';
import 'package:fayton_design/data/exception/app_exception.dart';
import 'package:fayton_design/data/repository/auth_repository.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authRepository) : super(const LoginInitial());

  final AuthRepository _authRepository;

  Future<void> login(LoginInput input) async {
    if (state is LoginLoading) return;
    emit(const LoginLoading());

    try {
      final model = await _authRepository.login(input);
      if (!isClosed) emit(LoginSuccess(model));
    } on AppException catch (exception) {
      if (!isClosed) emit(LoginFailure(exception.message));
    }
  }
}
