import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_button.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_text_field.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_title_text.dart';
import 'package:full_stack_todo_app/core/constants/app_images.dart';

import '../../../core/common/widgets/app_subtitle_text.dart';
import '../../../core/common/widgets/app_title_and_logo.dart';
import '../../../core/common/widgets/textfield_title_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 18),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTitleAndLogo(),
                SizedBox(height: 28),
                AppText(text: 'Welcome Back'),
                SizedBox(height: 8),
                AppSubtitleText(text: 'Log in to pick up where you left off.'),
                SizedBox(height: 29),
                TextfieldTitleText(text: 'Email'),
                SizedBox(height: 7),
                AppTextField(
                  borderRadius: 12,
                  prefixIcon: Icon(Icons.email_outlined),
                  hint: 'Enter your mail account',
                ),
                SizedBox(height: 17),
                TextfieldTitleText(text: 'Password'),
                SizedBox(height: 7),
                AppTextField(
                  hint: 'Enter a strong password',
                  borderRadius: 12,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: Icon(Icons.remove_red_eye),
                ),
                SizedBox(height: 14.5),
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5146D9),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                AppButton(text: 'Log in'),
                SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Divider(height: 1, color: Color(0xFF9C9BB3)),
                    ),
                    SizedBox(width: 12),
                    Text('or continue with'),
                    SizedBox(width: 12),
                    Expanded(
                      child: Divider(height: 1, color: Color(0xFF9C9BB3)),
                    ),
                  ],
                ),
                SizedBox(height: 22),
                Center(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0xFFD6D4EA)),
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
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color(0xFF5146D9),
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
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
    );
  }
}
