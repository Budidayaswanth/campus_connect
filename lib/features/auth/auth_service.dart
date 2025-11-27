import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../../core/firebase_service.dart';
import 'app_user.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth? _auth;
  AppUser? _user;

  AppUser? get user => _user;

  AuthService() : _auth = FirebaseService.isInitialized ? FirebaseAuth.instance : null {
    if (FirebaseService.isInitialized) {
      _auth!.authStateChanges().listen((User? user) {
        if (user != null) {
          _user = AppUser(uid: user.uid, email: user.email);
        } else {
          _user = null;
        }
        notifyListeners();
      });
    } else {
      // Mock mode: Start logged out
      _user = null;
    }
  }

  Future<String?> signIn(String email, String password) async {
    if (FirebaseService.isInitialized) {
      try {
        await _auth!.signInWithEmailAndPassword(email: email, password: password);
        return null; // Success
      } on FirebaseAuthException catch (e) {
        return e.message;
      } catch (e) {
        return "An unknown error occurred";
      }
    } else {
      // Mock login
      if (email.isNotEmpty && password.isNotEmpty) {
        _user = AppUser(uid: 'mock_user_123', email: email);
        notifyListeners();
        return null;
      }
      return "Invalid credentials";
    }
  }

  Future<String?> signUp(String email, String password) async {
    if (FirebaseService.isInitialized) {
      try {
        await _auth!.createUserWithEmailAndPassword(email: email, password: password);
        return null; // Success
      } on FirebaseAuthException catch (e) {
        return e.message;
      } catch (e) {
        return "An unknown error occurred";
      }
    } else {
       // Mock signup
       _user = AppUser(uid: 'mock_user_123', email: email);
       notifyListeners();
       return null;
    }
  }

  Future<void> signOut() async {
    if (FirebaseService.isInitialized) {
      await _auth!.signOut();
    } else {
      // Mock signout
      _user = null;
      notifyListeners();
    }
  }
}
