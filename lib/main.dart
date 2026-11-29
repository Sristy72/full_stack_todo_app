import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/features/splash/splash_screen.dart';

main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
    );
  }
}
