import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_training/features/authentication/exceptions/auth_exception.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;

  AuthRepository(this._firebaseAuth);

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
      throw AuthException(_getErrorMessage(e.code));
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
      throw AuthException(_getErrorMessage(e.code));
    }
  }

  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getErrorMessage(e.code));
    }
  }

  Future<String> getIdToken({bool forceRefresh = false}) async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw const AuthException('يجب تسجيل الدخول أولاً.');
    }

    final token = await user.getIdToken(forceRefresh);

    if (token == null) {
      throw const AuthException('تعذر الحصول على رمز المصادقة.');
    }

    return token;
  }

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.userChanges();


  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(
      email: email,
    );
  }
  String _getErrorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح.';

      case 'user-disabled':
        return 'تم تعطيل هذا الحساب.';

      case 'user-not-found':
        return 'لا يوجد حساب بهذا البريد الإلكتروني.';

      case 'wrong-password':
        return 'كلمة المرور غير صحيحة.';

      case 'invalid-credential':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مستخدم بالفعل.';

      case 'weak-password':
        return 'كلمة المرور ضعيفة.';

      case 'operation-not-allowed':
        return 'طريقة تسجيل الدخول هذه غير مفعّلة.';

      case 'too-many-requests':
        return 'محاولات كثيرة، حاول مرة أخرى لاحقاً.';

      case 'network-request-failed':
        return 'تحقق من اتصال الإنترنت وحاول مرة أخرى.';

      default:
        return 'حدث خطأ أثناء المصادقة، حاول مرة أخرى.';
    }
  }
}
