import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/register_cubit.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<RegisterCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Register', style: AppTypography.heading2),
        ),
        body: const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: RegisterForm(),
        ),
      ),
    );
  }
}

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registration successful')),
          );
          context.go('/login');
        } else if (state is RegisterErrorState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      child: BlocBuilder<RegisterCubit, RegisterState>(
        builder: (context, state) {
          if (state is RegisterLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RegisterFormState) {
            final email = state.email;
            final password = state.password;
            final confirmPassword = state.confirmPassword;
            final emailError = state.emailError;
            final passwordError = state.passwordError;
            final confirmPasswordError = state.confirmPasswordError;
            final isFormValid = state.isFormValid;

            return Form(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  children: [
                    TextFormField(
                      initialValue: email,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        errorText: emailError,
                      ),
                      onChanged: (value) =>
                          context.read<RegisterCubit>().updateEmail(value),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      initialValue: password,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        errorText: passwordError,
                      ),
                      obscureText: true,
                      onChanged: (value) =>
                          context.read<RegisterCubit>().updatePassword(value),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      initialValue: confirmPassword,
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        errorText: confirmPasswordError,
                      ),
                      obscureText: true,
                      onChanged: (value) => context
                          .read<RegisterCubit>()
                          .updateConfirmPassword(value),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ElevatedButton(
                      onPressed: isFormValid
                          ? () => context.read<RegisterCubit>().register()
                          : null,
                      child: const Text('Register'),
                    ),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Already have an account? Login'),
                    ),
                  ],
                ),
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
