import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth_training/core/errors/error_mapper.dart';
import 'package:firebase_auth_training/core/managers/error_strings.dart';
import 'package:firebase_auth_training/core/managers/session_config.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_training/features/authentication/data/exceptions/auth_exception.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepository(this._firebaseAuth, this._firestore);

  Future<UserCredential> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (name != null && name.trim().isNotEmpty) {
        try {
          await credential.user?.updateDisplayName(name.trim());
        } catch (_) {
          // Profile update is non-fatal if user account is already created
        }
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthException(ErrorMapper.auth(e.code));
    }
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(ErrorMapper.auth(e.code));
    }
  }

  Future<void> signOut() async {
    // Wait for pending offline writes to finish before signing out.
    try {
      await _firestore.waitForPendingWrites().timeout(
        SessionConfig.pendingWritesTimeout,
      );
    } on TimeoutException {
      throw const AuthException(ErrorStrings.pendingSync);
    }

    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw AuthException(ErrorMapper.auth(e.code));
    }

    // Do NOT call `_firestore.terminate()` / `clearPersistence()` here:
    // in FlutterFire it permanently shuts down the `FirebaseFirestore.instance`
    // singleton and causes subsequent re-logins in the same session to hang.
    // User isolation is enforced by clearing Riverpod user providers on sign-out
    // and scoping Firestore collections under `users/{uid}/tasks`.
  }

  Future<String> getIdToken({bool forceRefresh = false}) async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw const AuthException(ErrorStrings.signInRequired);
    }

    final token = await user.getIdToken(forceRefresh);

    if (token == null) {
      throw const AuthException(ErrorStrings.tokenFailed);
    }

    return token;
  }

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.userChanges();


  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthException(ErrorMapper.auth(e.code));
    }
  }
}
