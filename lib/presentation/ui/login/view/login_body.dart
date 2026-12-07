import 'package:fayton_design/presentation/components/button/primary_button.dart';
import 'package:fayton_design/presentation/components/field/primary_text_field.dart';
import 'package:fayton_design/presentation/core/constants/app_assets.dart';
import 'package:fayton_design/presentation/core/constants/app_strings.dart';
import 'package:fayton_design/presentation/core/phone_input_formatter.dart';
import 'package:fayton_design/presentation/core/theme/app_colors.dart';
import 'package:fayton_design/presentation/ui/forgotten%20password/view/password_page.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_cubit.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_state.dart';
import 'package:fayton_design/presentation/ui/login/provider/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final provider = context.watch<LoginProvider>();

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final isLoading = state is LoginLoading;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              SizedBox(height: isKeyboardOpen ? 10 : 70),
              Image.asset(
                AppAssets.logo,
                height: isKeyboardOpen ? 40.5 : 57.9,
                width: isKeyboardOpen ? 127 : 175,
              ),
              SizedBox(height: isKeyboardOpen ? 20 : 118.2),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        const Text(
                          AppStrings.welcome,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        PrimaryTextField(
                          controller: provider.phoneController,
                          hintText: AppStrings.phoneHint,
                          prefixText: AppStrings.phonePrefix,
                          error: provider.phoneError,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [PhoneInputFormatter()],
                          isEditable: !isLoading,
                          onTextChanged: provider.updatePhone,
                        ),
                        const SizedBox(height: 12),
                        PrimaryTextField(
                          controller: provider.passwordController,
                          focusNode: provider.passwordFocus,
                          hintText: AppStrings.password,
                          error: provider.passwordError,
                          keyboardType: TextInputType.visiblePassword,
                          inputAction: TextInputAction.done,
                          isObscure: !provider.isPasswordVisible,
                          isEditable: !isLoading,
                          onTextChanged: provider.updatePassword,
                          onTapSuffix: provider.togglePasswordVisibility,
                          suffix: Icon(
                            provider.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.hint,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: isLoading
                                ? null
                                : () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const PasswordPage(),
                                    ),
                                  ),
                            child: const Text(
                              AppStrings.forgotPassword,
                              style: TextStyle(
                                color: AppColors.link,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        PrimaryButton(
                          title: AppStrings.signIn,
                          isLoading: isLoading,
                          isEnabled: provider.isFormValid,
                          onTap: () =>
                              context.read<LoginCubit>().login(provider.input),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              AppStrings.noAccount,
                              style: TextStyle(fontSize: 16),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                AppStrings.createAccount,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.link,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
