
import 'package:flutter/material.dart';
import 'package:full_stack_todo_app/core/constants/app_images.dart';

class AppTitleAndLogo extends StatelessWidget {
  const AppTitleAndLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(alignment: Alignment.center,
      child: Column(
        children: [
          SizedBox(
            height: 76,
            width: 76,
            child: Image.asset(AppImages.appLogo),
          ),
          const SizedBox(height: 9),
          Text.rich(
            TextSpan(
              text: 'Task',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1B1A2E),
              ),
              children: [
                TextSpan(
                  text: 'Flow',
                  style: const TextStyle(
                    color: Color(0xFF5146D9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
