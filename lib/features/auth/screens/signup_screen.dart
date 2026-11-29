import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_button.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_subtitle_text.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_text_field.dart';
import 'package:full_stack_todo_app/core/common/widgets/app_title_text.dart';
import 'package:full_stack_todo_app/core/common/widgets/textfield_title_text.dart';
import 'package:full_stack_todo_app/features/auth/widgets/navigator_screen.dart';

import '../../../core/common/widgets/app_title_and_logo.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: 'Create Account'),
                SizedBox(height: 6),
                AppSubtitleText(
                  text: 'Set up your TaskFlow profile in a minute',
                ),
                SizedBox(height: 13),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextfieldTitleText(text: 'First Name'),
                          SizedBox(height: 7),
                          AppTextField(
                            borderRadius: 12,
                            hint: 'enter first name',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextfieldTitleText(text: 'Last Name'),
                          SizedBox(height: 7),
                          AppTextField(
                            borderRadius: 12,
                            hint: 'enter last name',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 13),
                TextfieldTitleText(text: 'Username'),
                SizedBox(height: 7),
                AppTextField(borderRadius: 12, hint: 'Enter Username'),
                SizedBox(height: 13),
                TextfieldTitleText(text: 'Email Address'),
                SizedBox(height: 7,),
                AppTextField(
                  borderRadius: 12,
                  hint: 'Enter mail address',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                SizedBox(height: 13,),
                TextfieldTitleText(text: 'Phone Number'),
                SizedBox(height: 7,),
                AppTextField(borderRadius: 12, hint: 'Enter phone number',),
                SizedBox(height: 13,),
                TextfieldTitleText(text: 'Password'),
                SizedBox(height: 7,),
                AppTextField(borderRadius: 12, hint: 'Enter password', prefixIcon: Icon(Icons.lock_outline), suffixIcon: Icon(Icons.remove_red_eye_outlined),),
                SizedBox(height: 13,),
                TextfieldTitleText(text: 'Confirm Password'),
                SizedBox(height: 7,),
                AppTextField(borderRadius: 12, hint: 'Re-enter password', prefixIcon: Icon(Icons.lock_reset),suffixIcon: Icon(Icons.remove_red_eye_outlined),),
                SizedBox(height: 20,),
                AppButton(text: 'Create Account'),
                SizedBox(height: 20,),
                AppAuthFooter(message: 'Already have an account?', buttonText: 'Log In', onPressed: (){Navigator.pop(context);})
              ],
            ),
          ),
        ),
      ),
    );
  }
}
