import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Email & Password Sign In
  Future<UserCredential?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error during sign in: $e');
      rethrow;
    }
  }

  // Email & Password Sign Up
  Future<UserCredential?> createUserWithEmailAndPassword(String email, String password, String name) async {
    try {
      print('AuthService: Attempting to create user with email: $email');
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      
      print('AuthService: User created successfully: ${userCredential.user?.uid}');
      
      // Temporarily skip Firestore profile creation until Firestore is enabled
      // TODO: Re-enable this after setting up Firestore
      /*
      // Create user profile in Firestore (don't fail if this doesn't work)
      if (userCredential.user != null) {
        print('AuthService: Creating user profile in Firestore...');
        try {
          await _createUserProfile(userCredential.user!, name);
          print('AuthService: User profile created in Firestore');
        } catch (profileError) {
          print('AuthService: Warning - Firestore profile creation failed: $profileError');
          // Don't fail the signup if profile creation fails
          // The user account is still created successfully
        }
      } else {
        print('AuthService: Warning - user is null after creation');
      }
      */
      
      print('AuthService: Returning userCredential: ${userCredential.user?.email}');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('AuthService: Firebase Auth Error during signup: ${e.code} - ${e.message}');
      switch (e.code) {
        case 'weak-password':
          throw 'The password provided is too weak.';
        case 'email-already-in-use':
          throw 'An account already exists for that email.';
        case 'invalid-email':
          throw 'The email address is not valid.';
        case 'operation-not-allowed':
          throw 'Email/password accounts are not enabled. Please contact support.';
        default:
          throw 'Signup failed: ${e.message}';
      }
    } catch (e) {
      print('AuthService: Unexpected error during signup: $e');
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // Google Sign In
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      
      // Create user profile in Firestore if new user
      if (userCredential.user != null) {
        await _createUserProfileIfNotExists(userCredential.user!);
      }
      
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error during Google sign in: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error during Google sign in: $e');
      rethrow;
    }
  }

  // Create user profile in Firestore
  Future<void> _createUserProfile(User user, String name) async {
    try {
      print('_createUserProfile: Creating user model for ${user.email}');
      final userModel = UserModel(
        id: user.uid,
        email: user.email ?? '',
        name: name,
        profilePhoto: user.photoURL,
        createdAt: DateTime.now(),
      );

      print('_createUserProfile: Saving to Firestore at users/${user.uid}');
      await _firestore.collection('users').doc(user.uid).set(userModel.toMap());
      print('_createUserProfile: User profile saved to Firestore successfully');
    } catch (e) {
      print('_createUserProfile: Error creating user profile in Firestore: $e');
      // Don't rethrow here as the user account was created successfully
      // We can retry profile creation later
    }
  }

  // Create user profile if not exists
  Future<void> _createUserProfileIfNotExists(User user) async {
    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      
      if (!doc.exists) {
        final userModel = UserModel(
          id: user.uid,
          email: user.email ?? '',
          name: user.displayName,
          profilePhoto: user.photoURL,
          createdAt: DateTime.now(),
        );

        await _firestore.collection('users').doc(user.uid).set(userModel.toMap());
        print('New user profile created for Google sign-in');
      }
    } catch (e) {
      print('Error creating user profile for Google sign-in: $e');
    }
  }

  // Get user profile from Firestore
  Future<UserModel?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error getting user profile: $e');
      return null;
    }
  }

  // Update user profile
  Future<void> updateUserProfile(String userId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('users').doc(userId).update(data);
    } catch (e) {
      print('Error updating user profile: $e');
      rethrow;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      print('Error during sign out: $e');
      rethrow;
    }
  }
}