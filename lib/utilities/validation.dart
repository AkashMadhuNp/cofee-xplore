class AuthValidators {
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) return 'Please enter your email';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value, {int minLength = 6}) {
    if (value?.isEmpty ?? true) return 'Please enter your password';
    if (value!.length < minLength) return 'Password must be at least $minLength characters';
    return null;
  }

  static String? validateSignUpPassword(String? value) {
    if (value?.isEmpty ?? true) return 'Please enter your password';
    if (value!.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)').hasMatch(value)) {
      return 'Password must contain both letters and numbers';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value?.isEmpty ?? true) return 'Please confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  static String? validateName(String? value, {int minLength = 2}) {
    if (value?.isEmpty ?? true) return 'Please enter your name';
    if (value!.length < minLength) return 'Name must be at least $minLength characters';
    return null;
  }
}