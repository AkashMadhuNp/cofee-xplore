// auth_widgets.dart - Common widgets for auth screens
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:cofee_explorer/widgets/custom_textform.dart';

class AuthAnimationSection extends StatelessWidget {
  final double size;
  
  const AuthAnimationSection({
    super.key,
    this.size = 180,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(size / 2),
        ),
        child: Lottie.asset(
          "assets/coffee time loading.json",
          height: size - 20,
          width: size - 20,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}





// Common validation functions
