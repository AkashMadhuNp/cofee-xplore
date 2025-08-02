// base_auth_screen.dart - Base class for auth screens
import 'package:flutter/material.dart';

abstract class BaseAuthScreen extends StatefulWidget {
  const BaseAuthScreen({super.key});
}

abstract class BaseAuthScreenState<T extends BaseAuthScreen> extends State<T> {
  final formKey = GlobalKey<FormState>();
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: screenHeight - 
                MediaQuery.of(context).padding.top - 
                MediaQuery.of(context).padding.bottom,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.08,
                vertical: 20,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: buildContent(context, screenHeight),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  // Abstract method to be implemented by subclasses
  List<Widget> buildContent(BuildContext context, double screenHeight);
  
  // Common spacing helpers
  Widget verticalSpace(double screenHeight, double percentage) {
    return SizedBox(height: screenHeight * percentage);
  }
  
  Widget fixedSpace(double height) {
    return SizedBox(height: height);
  }
}