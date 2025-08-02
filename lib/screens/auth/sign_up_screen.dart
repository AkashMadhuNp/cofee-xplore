import 'package:cofee_explorer/services/auth/firebase_auth.dart';
import 'package:cofee_explorer/utilities/validation.dart';
import 'package:cofee_explorer/widgets/auth/auth_button.dart';
import 'package:cofee_explorer/widgets/auth/auth_common.dart';
import 'package:cofee_explorer/widgets/auth/auth_divider.dart';
import 'package:cofee_explorer/widgets/auth/auth_email.dart';
import 'package:cofee_explorer/widgets/auth/auth_passwordfield.dart';
import 'package:cofee_explorer/widgets/auth/base_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cofee_explorer/widgets/custom_textform.dart';

class SignUpScreen extends BaseAuthScreen {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends BaseAuthScreenState<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreeToTerms = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    // Validate form
    if (!formKey.currentState!.validate()) return;

    // Check terms agreement
    if (!_agreeToTerms) {
      _showErrorMessage('Please agree to Terms & Conditions');
      return;
    }

    // Start loading
    setState(() => _isLoading = true);

    try {
      final result = await AuthService.signUpWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        fullName: _nameController.text.trim(),
      );

      if (!mounted) return;

      if (result.isSuccess) {
        _showSuccessMessage('Account created successfully! Welcome aboard!');
        
        // Navigate to home screen or dashboard after a short delay
        await Future.delayed(const Duration(seconds: 1));
        if (mounted) {
          // Navigator.of(context).pushReplacementNamed('/home');
          // For now, just pop back to login
          Navigator.of(context).pop();
        }
      } else {
        _showErrorMessage(result.errorMessage!);
      }
    } catch (e) {
      if (mounted) {
        _showErrorMessage('An unexpected error occurred. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleGoogleSignUp() async {
    setState(() => _isLoading = true);

    try {
      // Implement Google Sign In here when you add the dependency
      // final result = await AuthService.signInWithGoogle();

      // For now, show a placeholder message
      _showErrorMessage('Google Sign In not implemented yet');

      if (!mounted) return;

      // if (result.isSuccess) {
      //   _showSuccessMessage('Welcome!');
      //   Navigator.of(context).pushReplacementNamed('/home');
      // } else {
      //   _showErrorMessage(result.errorMessage!);
      // }
    } catch (e) {
      if (mounted) {
        _showErrorMessage('Failed to sign up with Google. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _handleLogin() {
    Navigator.of(context).pop();
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  List<Widget> buildContent(BuildContext context, double screenHeight) {
    final theme = Theme.of(context);
    
    return [
      verticalSpace(screenHeight, 0.03),
      
      // Animation
      const AuthAnimationSection(size: 160),
      verticalSpace(screenHeight, 0.03),
      
      // Form fields
      _buildNameField(),
      fixedSpace(20),
      EmailField(controller: _emailController),
      fixedSpace(20),
      PasswordField(
        controller: _passwordController,
        hintText: "Create Password",
        helperText: "Minimum 8 characters with letters & numbers",
        textInputAction: TextInputAction.next,
        validator: AuthValidators.validateSignUpPassword,
      ),
      fixedSpace(20),
      PasswordField(
        controller: _confirmPasswordController,
        hintText: "Confirm Password",
        helperText: "Re-enter your password",
        textInputAction: TextInputAction.done,
        validator: (value) => AuthValidators.validateConfirmPassword(
          value, 
          _passwordController.text,
        ),
        onFieldSubmitted: (_) => _handleSignUp(),
      ),
      verticalSpace(screenHeight, 0.02),
      
      // Terms and Conditions checkbox
      _buildTermsCheckbox(theme),
      verticalSpace(screenHeight, 0.03),
      
      // Sign up button
      AuthButton(
        text: _isLoading ? 'Creating Account...' : 'Create Account',
        onPressed: _isLoading ? null : _handleSignUp,
        isPrimary: true,
      ),
      verticalSpace(screenHeight, 0.03),
      
      // Divider
      const AuthDivider(),
      verticalSpace(screenHeight, 0.03),
      
      
      
      // Login button
      AuthButton(
        text: 'Sign In Instead',
        onPressed: _isLoading ? null : _handleLogin,
        isPrimary: false,
      ),
      
      verticalSpace(screenHeight, 0.03),
    ];
  }

  Widget _buildNameField() {
    return CustomTextForm(
      controller: _nameController,
      hintText: "Enter your Full Name",
      helperText: "This will be displayed on your profile",
      prefixIcon: Icons.person_outline,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      validator: AuthValidators.validateName,
    );
  }

  Widget _buildTermsCheckbox(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Transform.scale(
            scale: 1.1,
            child: Checkbox(
              value: _agreeToTerms,
              onChanged: _isLoading ? null : (value) {
                setState(() => _agreeToTerms = value ?? false);
              },
              activeColor: theme.colorScheme.surface,
              checkColor: theme.colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: theme.colorScheme.surface.withOpacity(0.8),
                    height: 1.4,
                  ),
                  children: [
                    const TextSpan(text: 'I agree to the '),
                    TextSpan(
                      text: 'Terms & Conditions',
                      style: TextStyle(
                        color: theme.colorScheme.surface,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _showTermsDialog(),
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: theme.colorScheme.surface,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _showPrivacyDialog(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terms & Conditions'),
        content: const SingleChildScrollView(
          child: Text(
            'Welcome to Coffee Explorer!\n\n'
            '1. By using this app, you agree to these terms.\n'
            '2. You must provide accurate information during registration.\n'
            '3. You are responsible for maintaining the security of your account.\n'
            '4. We reserve the right to terminate accounts that violate our policies.\n'
            '5. The app is provided "as is" without warranties.\n\n'
            'For complete terms, please visit our website.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'Your Privacy Matters\n\n'
            '• We collect only necessary information for app functionality.\n'
            '• Your email and name are stored securely in Firebase.\n'
            '• We do not share your personal information with third parties.\n'
            '• You can delete your account and data at any time.\n'
            '• We use industry-standard security measures.\n\n'
            'For our complete privacy policy, please visit our website.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}