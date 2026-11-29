import 'package:flutter/material.dart';
import '../../theme/app_dimentions.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? textColor;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false, this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20)
      ),
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF5146D9),
          disabledBackgroundColor: Color(0xFF5146D9),
          // foregroundColor: Colors.white,
          // disabledForegroundColor: Colors.white,
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(),
        )
            : Text(text, style: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 16),),
      ),
    );
  }
}