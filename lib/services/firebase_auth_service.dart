import 'package:firebase_auth/firebase_auth.dart';

import '../contract/services.dart';

class FirebaseAuthService implements AuthService{
  late FirebaseAuth _auth;

  FirebaseAuthService({FirebaseAuth? auth}) { // incase we send through constructor we use that one
    if (auth != null) {
      _auth = auth;
    } else {
      _auth = FirebaseAuth.instance;
    }
  }

  @override
  String? get currentEmail {
    User? user = _auth.currentUser;

    if (user == null) return null;

    return user.email;
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch(e) {
      throw AuthFailure(e.message ?? e.code);
    }
  }

  @override
  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch(e) {
      throw AuthFailure(e.message ?? e.code);
    } 
  }

  @override
  Future<void> signOut() {
    return _auth.signOut();
  }
}

