import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Sign Up
  Future<String?> signUp(String email, String password, String name) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      print('🔵 SignUp - Creating user: $email');

      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      print('✅ SignUp - User created: ${userCredential.user!.uid}');

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'name': name,
        'email': email,
        'createdAt': DateTime.now(),
      });

      print('✅ SignUp - Data saved to Firestore');

      _setLoading(false);
      return null;
    } on FirebaseAuthException catch (e) {
      print('❌ SignUp - FirebaseAuthException: ${e.code} - ${e.message}');
      final errorMsg = _getErrorMessage(e);
      _errorMessage = errorMsg;
      _setLoading(false);
      return errorMsg;
    } catch (e) {
      print('❌ SignUp - General Error: $e');
      final errorMsg = 'Something went wrong: $e';
      _errorMessage = errorMsg;
      _setLoading(false);
      return errorMsg;
    }
  }

  // Login - Returns a Map containing 'message' and optionally 'isUserNotFound'
  Future<Map<String, dynamic>?> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      print('🔵 Login - Attempting login: $email');

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      print('✅ Login - Success: ${userCredential.user!.uid}');
      _setLoading(false);
      return null;
    } on FirebaseAuthException catch (e) {
      print('❌ Login - FirebaseAuthException: ${e.code} - ${e.message}');
      final errorMsg = _getErrorMessage(e);
      _errorMessage = errorMsg;
      _setLoading(false);
      
      return {
        'message': errorMsg,
        'isUserNotFound': e.code == 'user-not-found' || e.code == 'invalid-credential',
        'code': e.code,
      };
    } catch (e) {
      print('❌ Login - General Error: $e');
      final errorMsg = 'Something went wrong: $e';
      _errorMessage = errorMsg;
      _setLoading(false);
      return {'message': errorMsg, 'isUserNotFound': false};
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      print('🔵 Logout - Logging out');
      await _auth.signOut();
      print('✅ Logout - Success');
    } catch (e) {
      print('❌ Logout - Error: $e');
    }
  }

  // Get user data from Firestore
  Future<Map<String, dynamic>?> getUserData() async {
    try {
      if (_user == null) {
        print('❌ GetUserData - No user logged in');
        return null;
      }

      print('🔍 GetUserData - Fetching for UID: ${_user!.uid}');

      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(_user!.uid)
          .get();

      if (doc.exists) {
        print('✅ GetUserData - Data found: ${doc.data()}');
        return doc.data() as Map<String, dynamic>;
      } else {
        print('❌ GetUserData - No document found');
        return null;
      }
    } catch (e) {
      print('❌ GetUserData - Error: $e');
      return null;
    }
  }

  String _getErrorMessage(FirebaseAuthException e) {
    print('🔍 Getting error message for: ${e.code}');
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email. Please sign up to create one.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
        // Modern Firebase returns this for both non-existent users and wrong passwords
        return 'Invalid email or password. If you don\'t have an account, please sign up.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      default:
        return 'Authentication failed: ${e.message ?? e.code}';
    }
  }
}
