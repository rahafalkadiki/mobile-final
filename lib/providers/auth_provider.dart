import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthProvider extends ChangeNotifier {
  final _auth = FirebaseAuth.instance;
  Future<void>? _googleReady;

  bool isLoading = false;
  String? errorKey; // a key in the translation files

  User? get user => _auth.currentUser;

  Future<bool> login(String email, String password) => _run(() async {
        await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
      });

  Future<bool> signUp(String name, String email, String password) => _run(() async {
        final result = await _auth.createUserWithEmailAndPassword(
            email: email.trim(), password: password);
        await result.user?.updateDisplayName(name.trim());
        await result.user?.reload();
      });

    Future<bool> signInWithGoogle() => _run(() async {
        if (kIsWeb) {
          // Website: Firebase opens the Google popup.
          await _auth.signInWithPopup(GoogleAuthProvider());
          return;
        }
        // Phone: use the google_sign_in package.
        await _initGoogle();
        final account = await GoogleSignIn.instance.authenticate();
        final credential = GoogleAuthProvider.credential(
            idToken: account.authentication.idToken);
        await _auth.signInWithCredential(credential);
      });

  Future<void> logout() async {
    await _auth.signOut();
    if (!kIsWeb) {
      try {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    } catch (e) {
      debugPrint('Google sign out: $e');
    }
    }
    notifyListeners();
  }

  void clearError() {
    errorKey = null;
    notifyListeners();
  }

  // Google Sign-In must be initialized only once.
  Future<void> _initGoogle() => _googleReady ??= GoogleSignIn.instance.initialize();

  // Shared loading and error handling for all sign in methods.
  Future<bool> _run(Future<void> Function() action) async {
    isLoading = true;
    errorKey = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on FirebaseAuthException catch (e) {
      errorKey = switch (e.code) {
        'invalid-credential' || 'wrong-password' || 'user-not-found' => 'error_credentials',
        'email-already-in-use' => 'error_email_used',
        'weak-password' => 'error_weak_password',
        'invalid-email' => 'error_email',
        'network-request-failed' => 'error_network',
        _ => 'error_general',
      };
      return false;
    } catch (e) {
      debugPrint('Sign in failed: $e');
      errorKey = 'error_general';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
