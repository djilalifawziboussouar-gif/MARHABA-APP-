// lib/providers/auth_provider.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isAdmin = false;
  bool _isLoading = false;
  Map<String, dynamic>? _userData;

  AuthProvider() {
    _user = FirebaseService.currentUser;
    if (_user != null) {
      _checkAdminStatus();
      _fetchUserData();
    }
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      _user = user;
      if (user != null) {
        _checkAdminStatus();
        _fetchUserData();
      } else {
        _isAdmin = false;
        _userData = null;
      }
      notifyListeners();
    });
  }

  User? get user => _user;
  bool get isAdmin => _isAdmin;
  bool get isLoading => _isLoading;
  Map<String, dynamic>? get userData => _userData;

  Future<void> _checkAdminStatus() async {
    _isAdmin = await FirebaseService.isUserAdmin();
    notifyListeners();
  }

  Future<void> _fetchUserData() async {
    if (_user == null) return;
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(_user!.uid)
          .get();
      if (doc.exists) {
        _userData = doc.data() as Map<String, dynamic>;
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching user data: $e");
    }
  }

  Future<String?> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
      if (_user != null) {
        await _checkAdminStatus();
        await _fetchUserData();
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> signUp(String email, String password, String name) async {
    _isLoading = true;
    notifyListeners();
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      
      User? user = userCredential.user;

      if (user != null) {
        await user.updateDisplayName(name);
        
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'fullName': name,
          'email': email,
          'points': 0,
          'isAdmin': false,
          'bio': 'Exploring Algeria with Marhaba!',
          'profileImage': '', // Path or URL
          'createdAt': FieldValue.serverTimestamp(),
        });

        await user.reload();
        _user = FirebaseAuth.instance.currentUser;
        await _fetchUserData();
      }
      
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> updateProfile({required String name, required String bio, String? profileImagePath}) async {
    _isLoading = true;
    notifyListeners();
    try {
      if (_user != null) {
        // 1. Update Auth Display Name
        await _user!.updateDisplayName(name);
        
        // 2. Update Firestore document
        Map<String, dynamic> updates = {
          'fullName': name,
          'bio': bio,
        };
        if (profileImagePath != null) {
          updates['profileImage'] = profileImagePath;
        }

        await FirebaseFirestore.instance.collection('users').doc(_user!.uid).update(updates);

        // 3. Refresh local state
        await _user!.reload();
        _user = FirebaseAuth.instance.currentUser;
        await _fetchUserData();
        
        return null;
      }
      return "No user logged in";
    } catch (e) {
      return e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> sendPasswordResetEmail(String email) async {
    _isLoading = true;
    notifyListeners();
    final trimmedEmail = email.trim();
    debugPrint('[AuthProvider] Sending password reset to: $trimmedEmail');
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: trimmedEmail);
      debugPrint('[AuthProvider] Password reset email sent successfully.');
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('[AuthProvider] FirebaseAuthException: code=${e.code} msg=${e.message}');
      if (e.code == 'user-not-found') {
        return 'No account found with this email address.';
      }
      return e.message;
    } catch (e) {
      debugPrint('[AuthProvider] Unexpected error: $e');
      return e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    _user = null;
    _userData = null;
    _isAdmin = false;
    notifyListeners();
  }
}
