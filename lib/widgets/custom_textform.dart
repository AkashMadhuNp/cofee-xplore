import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextForm extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String helperText;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final VoidCallback? onFieldSubmitted;
  final bool obscureText;
  final Widget? customSuffixIcon;

  const CustomTextForm({
    super.key, 
    required this.controller,
    this.hintText = "Enter text",
    this.helperText = "",
    this.prefixIcon = Icons.text_fields,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.onFieldSubmitted,
    this.obscureText = false,
    this.customSuffixIcon,
  });

  @override
  State<CustomTextForm> createState() => _CustomTextFormState();
}

class _CustomTextFormState extends State<CustomTextForm> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return TextFormField(
      style: GoogleFonts.inter(color: theme.colorScheme.surface, fontSize: 16),
      controller: widget.controller,
      obscureText: widget.obscureText,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autocorrect: !widget.obscureText,
      enableSuggestions: !widget.obscureText,
      decoration: InputDecoration(
        fillColor: theme.colorScheme.secondary,
        contentPadding: const EdgeInsets.all(15),
        filled: true,
        hintText: widget.hintText,
        helperText: widget.helperText.isNotEmpty ? widget.helperText : null,
        prefixIcon: Icon(widget.prefixIcon),
        suffixIcon: widget.customSuffixIcon ?? IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => widget.controller.clear(),
        ),
        hintStyle: GoogleFonts.inter(color: theme.colorScheme.surface, fontSize: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
      validator: widget.validator,
      onFieldSubmitted: widget.onFieldSubmitted != null 
        ? (value) => widget.onFieldSubmitted!()
        : null,
    );
  }
}
