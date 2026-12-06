import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_stack_todo_app/core/common/snackbars/app_snackbar.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_button.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_text_field.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_title_text.dart';
import 'package:full_stack_todo_app/core/constants/app_images.dart';
import 'package:full_stack_todo_app/core/utils/validators.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_event.dart';
import 'package:full_stack_todo_app/features/auth/bloc/auth_state.dart';
import 'package:full_stack_todo_app/features/auth/screens/change_password_screen.dart';
import 'package:full_stack_todo_app/features/auth/screens/signup_screen.dart';
import 'package:full_stack_todo_app/features/auth/widgets/navigator_screen.dart';
import 'package:full_stack_todo_app/features/home/screens/home_screen.dart';

import '../../../core/common/widgets/app_subtitle_text.dart';
import '../../../core/common/widgets/app_title_and_logo.dart';
import '../../../core/common/widgets/textfield_title_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusScope.of(context).unfocus();

    context.read<AuthBloc>().add(
      Login(
        username: _usernameController.text.trim(),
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
          if (!(ModalRoute.of(context)?.isCurrent ?? true)) {
            return;
          }

          if (state.status == AuthStatus.authenticated) {
            AppSnackbar.show(
              context,
              state.successMsg ?? 'Logged in successfully!',
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          } else if (state.status == AuthStatus.failure) {
            AppSnackbar.show(
              context,
              state.errorMsg ?? 'Login failed. Please try again.',
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == AuthStatus.loading;

          return Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 18),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTitleAndLogo(),
                      const SizedBox(height: 28),
                      AppText(text: 'Welcome Back'),
                      const SizedBox(height: 8),
                      AppSubtitleText(
                        text: 'Log in to pick up where you left off.',
                      ),
                      const SizedBox(height: 29),
                      TextfieldTitleText(text: 'Username'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _usernameController,
                        borderRadius: 12,
                        keyboardType: TextInputType.text,
                        prefixIcon: const Icon(Icons.person_outline),
                        hint: 'Enter your username',
                        validator: (value) => Validators.required(
                          value,
                          fieldName: 'Username',
                        ),
                      ),
                      const SizedBox(height: 17),
                      TextfieldTitleText(text: 'Password'),
                      const SizedBox(height: 7),
                      AppTextField(
                        controller: _passwordController,
                        hint: 'Enter a strong password',
                        borderRadius: 12,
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
                      const SizedBox(height: 14.5),
                      Align(
                        alignment: Alignment.topRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordScreen()));
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF5146D9),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AppButton(
                        text: 'Log in',
                        isLoading: isLoading,
                        onPressed: _onLoginPressed,
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: const [
                          Expanded(
                            child: Divider(
                              height: 1,
                              color: Color(0xFF9C9BB3),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text('or continue with'),
                          SizedBox(width: 12),
                          Expanded(
                            child: Divider(
                              height: 1,
                              color: Color(0xFF9C9BB3),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Center(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFFD6D4EA)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Image.asset(
                              AppImages.googleLogo,
                              width: 22,
                              height: 22,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      AppAuthFooter(
                        message: 'Don\'t have an account?',
                        buttonText: 'Sign Up',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ),
                          );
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
