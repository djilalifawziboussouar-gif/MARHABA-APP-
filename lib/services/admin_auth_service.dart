import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> checkAndPromoteAdmin(User user) async {
    if (user.email == 'admin@marhaba.com') {
      await _firestore.collection('users').doc(user.uid).set({
        'email': user.email,
        'isAdmin': true,
      }, SetOptions(merge: true));
      return true;
    }
    
    DocumentSnapshot doc = await _firestore.collection('users').doc(user.uid).get();
    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>?;
      return data?['isAdmin'] == true;
    }
    return false;
  }

  Future<UserCredential?> signInAdmin(String email, String password) async {
    try {
      if (email != "admin@marhaba.com") {
        throw Exception("Invalid admin credentials. Only admin@marhaba.com is allowed.");
      }
      
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Verify admin status
      bool hasAdminPrivileges = await checkAndPromoteAdmin(userCredential.user!);
      
      if (!hasAdminPrivileges) {
        await _auth.signOut();
        throw Exception("User does not have admin privileges.");
      }

      return userCredential;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;
}
