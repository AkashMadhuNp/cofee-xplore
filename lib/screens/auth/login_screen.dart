// refactored_login_screen.dart
import 'package:cofee_explorer/screens/auth/sign_up_screen.dart';
import 'package:cofee_explorer/screens/home_screen.dart';
import 'package:cofee_explorer/services/auth/firebase_auth.dart';
import 'package:cofee_explorer/utilities/validation.dart';
import 'package:cofee_explorer/widgets/auth/auth_button.dart';
import 'package:cofee_explorer/widgets/auth/auth_common.dart';
import 'package:cofee_explorer/widgets/auth/auth_divider.dart';
import 'package:cofee_explorer/widgets/auth/auth_email.dart';
import 'package:cofee_explorer/widgets/auth/auth_passwordfield.dart';
import 'package:cofee_explorer/widgets/auth/base_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends BaseAuthScreen {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseAuthScreenState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final result = await AuthService.signInWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (result.isSuccess) {
        // Navigate to home screen or dashboard
        _showSuccessMessage('Welcome back!');
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen(),));
      } else {
        _showErrorMessage(result.errorMessage!);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

 

  void _handleSignUp() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
    );
  }

  Future<void> _handleForgotPassword() async {
    final email = _emailController.text.trim();
    
    if (email.isEmpty) {
      _showErrorMessage('Please enter your email address first');
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await AuthService.sendPasswordResetEmail(email);

      if (!mounted) return;

      if (result.isSuccess) {
        _showSuccessMessage('Password reset email sent! Check your inbox.');
      } else {
        _showErrorMessage(result.errorMessage!);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  List<Widget> buildContent(BuildContext context, double screenHeight) {
    final theme = Theme.of(context);
    
    return [
      verticalSpace(screenHeight, 0.05),
      
      // Animation
      const AuthAnimationSection(size: 180),
      verticalSpace(screenHeight, 0.04),
      
      // Form fields
      EmailField(
        controller: _emailController,
      ),
      fixedSpace(20),
      PasswordField(
        controller: _passwordController,
        hintText: "Enter your Password",
        helperText: "Minimum 6 characters",
        validator: (value) => AuthValidators.validatePassword(value, minLength: 6),
        onFieldSubmitted: (_) => _handleLogin(),
      ),
      verticalSpace(screenHeight, 0.03),
      
      // Login button
      AuthButton(
        text: _isLoading ? 'Signing In...' : 'Sign In',
        onPressed: _isLoading ? null : _handleLogin,
        isPrimary: true,
      ),
      verticalSpace(screenHeight, 0.02),
      
      // Forgot password
      _buildForgotPasswordButton(theme),
      verticalSpace(screenHeight, 0.04),
      
      // Divider
      const AuthDivider(),
      verticalSpace(screenHeight, 0.03),
      
      // Google Sign In button
      verticalSpace(screenHeight, 0.02),
      
      // Sign up button
      AuthButton(
        text: 'Create Account',
        onPressed: _isLoading ? null : _handleSignUp,
        isPrimary: false,
      ),
      
      verticalSpace(screenHeight, 0.05),
    ];
  }

  Widget _buildForgotPasswordButton(ThemeData theme) {
    return Center(
      child: TextButton(
        onPressed: _isLoading ? null : _handleForgotPassword,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        child: Text(
          'Forgot Password?',
          style: GoogleFonts.inter(
            color: _isLoading 
                ? theme.colorScheme.surface.withOpacity(0.5)
                : theme.colorScheme.surface.withOpacity(0.9),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.underline,
            decorationColor: theme.colorScheme.surface.withOpacity(0.6),
          ),
        ),
      ),
    );
  }


}