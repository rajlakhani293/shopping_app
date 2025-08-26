import 'package:firebase_auth/firebase_auth.dart';

class Auth {
  final FirebaseAuth auth = FirebaseAuth.instance;

  // Method to sign out the current user
  Future<void> signOut() async {
    await auth.signOut();
  }

  // Method to delete the current user
  Future<void> deleteUser() async {
    User? user = auth.currentUser;
    user?.delete();
  }
}
