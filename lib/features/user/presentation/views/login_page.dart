import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/login_cubit.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Login', style: AppTypography.heading2)),
        body: const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: LoginForm(),
        ),
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login successful')),
          );
          context.pop();
        } else if (state is LoginErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          if (state is LoginLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is LoginFormState) {
            final email = state.email;
            final password = state.password;
            final emailError = state.emailError;
            final passwordError = state.passwordError;
            final isFormValid = state.isFormValid;

            return Form(
              child: Column(
                children: [
                  TextFormField(
                    initialValue: email,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      errorText: emailError,
                    ),
                    onChanged: (value) => context.read<LoginCubit>().updateEmail(value),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextFormField(
                    initialValue: password,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: passwordError,
                    ),
                    obscureText: true,
                    onChanged: (value) => context.read<LoginCubit>().updatePassword(value),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ElevatedButton(
                    onPressed: isFormValid
                        ? () => context.read<LoginCubit>().login()
                        : null,
                    child: const Text('Login'),
                  ),
                  TextButton(
                    onPressed: () => context.push('/register'),
                    child: const Text('Don\'t have an account? Register'),
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}