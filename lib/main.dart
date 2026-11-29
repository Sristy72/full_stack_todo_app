import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/theme/app_theme.dart';
import 'package:full_stack_todo_app/features/splash/splash_screen.dart';

void main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
