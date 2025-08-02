import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static User? get currentUser => _auth.currentUser;

  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  static Future<AuthResult> sendPasswordResetEmail(String email) async {
    try {
      if (email.trim().isEmpty) {
        return AuthResult.failure('Email address cannot be empty.');
      }

      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (!emailRegex.hasMatch(email.trim())) {
        return AuthResult.failure('Please enter a valid email address.');
      }

      print('Attempting to send password reset email to: ${email.trim()}');

      // Send password reset email WITHOUT ActionCodeSettings to avoid domain issues
      await _auth.sendPasswordResetEmail(email: email.trim());

      print('Password reset email sent successfully');
      return AuthResult.success();
      
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.code} - ${e.message}');
      return AuthResult.failure(_getAuthErrorMessage(e));
    } catch (e) {
      print('General exception in sendPasswordResetEmail: $e');
      return AuthResult.failure('Failed to send reset email. Please try again.');
    }
  }

  // // Alternative version with properly configured ActionCodeSettings
  // static Future<AuthResult> sendPasswordResetEmailWithCustomSettings(String email) async {
  //   try {
  //     // Validate email format first
  //     if (email.trim().isEmpty) {
  //       return AuthResult.failure('Email address cannot be empty.');
  //     }

  //     final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  //     if (!emailRegex.hasMatch(email.trim())) {
  //       return AuthResult.failure('Please enter a valid email address.');
  //     }

  //     print('Attempting to send password reset email to: ${email.trim()}');

  //     // Send password reset email with properly configured ActionCodeSettings
  //     await _auth.sendPasswordResetEmail(
  //       email: email.trim(),
  //       actionCodeSettings: ActionCodeSettings(
  //         handleCodeInApp: false,
  //         androidPackageName: 'com.example.coffeeexplorer', 
  //         androidInstallApp: true,
  //         androidMinimumVersion: '1', url: '',
  //       ),
  //     );

  //     print('Password reset email sent successfully');
  //     return AuthResult.success();
      
  //   } on FirebaseAuthException catch (e) {
  //     print('FirebaseAuthException: ${e.code} - ${e.message}');
  //     return AuthResult.failure(_getAuthErrorMessage(e));
  //   } catch (e) {
  //     print('General exception in sendPasswordResetEmail: $e');
  //     return AuthResult.failure('Failed to send reset email. Please try again.');
  //   }
  // }

  static Future<AuthResult> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Update display name
      await userCredential.user?.updateDisplayName(fullName);

      // Save user data to Firestore
      await _saveUserToFirestore(
        userId: userCredential.user!.uid,
        email: email.trim(),
        fullName: fullName,
      );

      return AuthResult.success();
    } on FirebaseAuthException catch (e) {
      return AuthResult.failure(_getAuthErrorMessage(e));
    } catch (e) {
      return AuthResult.failure('An unexpected error occurred. Please try again.');
    }
  }

  // Sign in with email and password
  static Future<AuthResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return AuthResult.success();
    } on FirebaseAuthException catch (e) {
      return AuthResult.failure(_getAuthErrorMessage(e));
    } catch (e) {
      return AuthResult.failure('An unexpected error occurred. Please try again.');
    }
  }

  // Sign out
  static Future<void> signOut() async {
    await Future.wait([
      _auth.signOut(),
    ]);
  }

  // Delete account
  static Future<AuthResult> deleteAccount() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        // Delete user data from Firestore
        await _firestore.collection('users').doc(user.uid).delete();
        // Delete user account
        await user.delete();
      }
      return AuthResult.success();
    } on FirebaseAuthException catch (e) {
      return AuthResult.failure(_getAuthErrorMessage(e));
    } catch (e) {
      return AuthResult.failure('Failed to delete account. Please try again.');
    }
  }

  // Save user data to Firestore
  static Future<void> _saveUserToFirestore({
    required String userId,
    required String email,
    required String fullName,
  }) async {
    await _firestore.collection('users').doc(userId).set({
      'uid': userId,
      'email': email,
      'fullName': fullName,
      'createdAt': FieldValue.serverTimestamp(),
      'lastLoginAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Enhanced error message handling
  static String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check your credentials.';
      case 'requires-recent-login':
        return 'Please sign in again to complete this action.';
      // Password reset specific errors
      case 'auth/invalid-email':
        return 'The email address is not valid.';
      case 'auth/user-not-found':
        return 'No user found with this email address.';
      case 'auth/missing-email':
        return 'Email address is required.';
      case 'auth/invalid-continue-uri':
        return 'The continue URL provided is invalid.';
      case 'auth/unauthorized-continue-uri':
        return 'The domain of the continue URL is not whitelisted.';
      case 'unauthorized-domain':
        return 'The configured domain is not authorized. Please try again.';
      default:
        return e.message ?? 'An error occurred. Please try again.';
    }
  }
}

// Result class for auth operations
class AuthResult {
  final bool isSuccess;
  final String? errorMessage;

  AuthResult._({required this.isSuccess, this.errorMessage});

  factory AuthResult.success() => AuthResult._(isSuccess: true);
  factory AuthResult.failure(String message) => AuthResult._(isSuccess: false, errorMessage: message);
}