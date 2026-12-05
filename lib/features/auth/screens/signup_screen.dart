import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_stack_todo_app/core/common/snackbars/app_snackbar.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_button.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_subtitle_text.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_text_field.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_title_text.dart';
import 'package:full_stack_todo_app/core/common/widgets/textfield_title_text.dart';
import 'package:full_stack_todo_app/core/utils/validators.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_event.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_state.dart';
import 'package:full_stack_todo_app/features/auth/widgets/navigator_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusScope.of(context).unfocus();

    context.read<AuthBloc>().add(
          Signup(
            username: _usernameController.text.trim(),
            email: _emailController.text.trim(),
            firstName: _firstNameController.text.trim(),
            lastName: _lastNameController.text.trim(),
            phoneNumber: _phoneController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthBloc, AuthState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == AuthStatus.authenticated) {
            AppSnackbar.show(
              context,
              state.successMsg ?? 'Account created successfully! Please log in.',
            );
            Navigator.pop(context);
          } else if (state.status == AuthStatus.failure) {
            AppSnackbar.show(
              context,
              state.errorMsg ?? 'Sign up failed. Please try again.',
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == AuthStatus.loading;

          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(text: 'Create Account'),
                      const SizedBox(height: 6),
                      AppSubtitleText(
                        text: 'Set up your TaskFlow profile in a minute',
                      ),
                      const SizedBox(height: 13),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextfieldTitleText(text: 'First Name'),
                                const SizedBox(height: 7),
                                AppTextField(
                                  controller: _firstNameController,
                                  borderRadius: 12,
                                  hint: 'enter first name',
                                  validator: (value) => Validators.required(
                                    value,
                                    fieldName: 'First name',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextfieldTitleText(text: 'Last Name'),
                                const SizedBox(height: 7),
                                AppTextField(
                                  controller: _lastNameController,
                                  borderRadius: 12,
                                  hint: 'enter last name',
                                  validator: (value) => Validators.required(
                                    value,
                                    fieldName: 'Last name',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      TextfieldTitleText(text: 'Username'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _usernameController,
                        borderRadius: 12,
                        hint: 'Enter Username',
                        validator: (value) => Validators.required(
                          value,
                          fieldName: 'Username',
                        ),
                      ),
                      const SizedBox(height: 13),
                      TextfieldTitleText(text: 'Email Address'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _emailController,
                        borderRadius: 12,
                        hint: 'Enter mail address',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 13),
                      TextfieldTitleText(text: 'Phone Number'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _phoneController,
                        borderRadius: 12,
                        hint: 'Enter phone number',
                        keyboardType: TextInputType.phone,
                        validator: Validators.phoneNumber,
                      ),
                      const SizedBox(height: 13),
                      TextfieldTitleText(text: 'Password'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _passwordController,
                        borderRadius: 12,
                        hint: 'Enter password',
                        obscureText: !state.isPasswordVisible,
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () {
                            context
                                .read<AuthBloc>()
                                .add(PasswordVisibilityCheck());
                          },
                          icon: Icon(
                            state.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        validator: Validators.password,
                      ),
                      const SizedBox(height: 13),
                      TextfieldTitleText(text: 'Confirm Password'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _confirmPasswordController,
                        borderRadius: 12,
                        hint: 'Re-enter password',
                        obscureText: !state.isConfirmPasswordVisible,
                        prefixIcon: const Icon(Icons.lock_reset),
                        suffixIcon: IconButton(
                          onPressed: () {
                            context
                                .read<AuthBloc>()
                                .add(ConfirmPasswordVisibilityCheck());
                          },
                          icon: Icon(
                            state.isConfirmPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        validator: (value) => Validators.confirmPassword(
                          value,
                          _passwordController.text,
                        ),
                      ),
                      const SizedBox(height: 20),
                      AppButton(
                        text: 'Create Account',
                        isLoading: isLoading,
                        onPressed: _onSignUpPressed,
                      ),
                      const SizedBox(height: 20),
                      AppAuthFooter(
                        message: 'Already have an account?',
                        buttonText: 'Log In',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
