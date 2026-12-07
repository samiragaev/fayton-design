import 'package:fayton_design/app/di/injection.dart';
import 'package:fayton_design/presentation/core/router/app_router.dart';
import 'package:fayton_design/presentation/shared/extensions/context_extensions.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_cubit.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_state.dart';
import 'package:fayton_design/presentation/ui/login/provider/login_provider.dart';
import 'package:fayton_design/presentation/ui/login/view/login_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void _onStateChanged(BuildContext context, LoginState state) {
    switch (state) {
      case LoginSuccess(:final model):
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.home,
          (_) => false,
          arguments: model.fullName ?? '',
        );
      case LoginFailure(:final message):
        context.showSnackBar(message, isError: true);
      case LoginInitial() || LoginLoading():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: Scaffold(
        body: SafeArea(
          child: BlocListener<LoginCubit, LoginState>(
            listener: _onStateChanged,
            child: ChangeNotifierProvider(
              create: (_) => LoginProvider(),
              child: const LoginBody(),
            ),
          ),
        ),
      ),
    );
  }
}
