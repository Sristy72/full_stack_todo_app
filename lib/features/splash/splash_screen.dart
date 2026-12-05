import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/constants/app_images.dart';
import 'package:full_stack_todo_app/core/di/injection.dart';
import 'package:full_stack_todo_app/core/network/service/auth_storage_service.dart';
import 'package:full_stack_todo_app/features/home/screens/home_screen.dart';

import '../auth/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed && mounted) {
        final isLoggedIn = getIt.isRegistered<AuthStorageService>()
            ? await getIt<AuthStorageService>().isLoggedIn()
            : false;

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                isLoggedIn ? const HomeScreen() : const LoginScreen(),
          ),
        );
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              AppImages.splash,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 120,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return LinearProgressIndicator(
                      value: _controller.value,
                      minHeight: 5,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.blue,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}