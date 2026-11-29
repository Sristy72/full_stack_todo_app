import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/common/widgets/apptext.dart';
import 'package:full_stack_todo_app/core/constants/app_images.dart';

import '../../../core/common/widgets/app_title_and_logo.dart';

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
        padding: const EdgeInsets.all(18.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTitleAndLogo(),
              SizedBox(height: 28),
              AppText(text: 'Welcome Back'),
              SizedBox(height: 8),
              Text(
                'Log in to pick up where you left off.',
                style: TextStyle(
                  color: Color(0xFF6B6A85),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 29,),
              Text("Email", style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700
              ),),
              SizedBox(height: 7,),

            ],
          ),
        ),
      ),
    );
  }
}
