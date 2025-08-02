import 'package:cofee_explorer/widgets/custom_textform.dart';
import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String helperText;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;
  final void Function(String)? onFieldSubmitted; // Fixed type

  const PasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.helperText,
    this.validator,
    this.textInputAction = TextInputAction.done,
    this.onFieldSubmitted,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return CustomTextForm(
      controller: widget.controller,
      hintText: widget.hintText,
      helperText: widget.helperText,
      prefixIcon: Icons.lock_outline,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      obscureText: _isObscured,
      customSuffixIcon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              _isObscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              size: 22,
            ),
            onPressed: () => setState(() => _isObscured = !_isObscured),
            splashRadius: 20,
          ),
          IconButton(
            icon: const Icon(Icons.clear, size: 20),
            onPressed: () => widget.controller.clear(),
            splashRadius: 20,
          ),
        ],
      ),
      validator: widget.validator,
      //onFieldSubmitted: widget.onFieldSubmitted, // Fixed this line
    );
  }
}
