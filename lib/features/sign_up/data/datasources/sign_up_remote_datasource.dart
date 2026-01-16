import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/errors/firebase_error_handler.dart';
import '../models/sign_up_model.dart';
import 'sign_up_datasource.dart';

class SignUpRemoteDataSource implements SignUpDataSource {
  final FirebaseAuth firebaseAuth;
  SignUpRemoteDataSource({FirebaseAuth? firebaseAuth})
      : firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  @override
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException code: ${e.code}');
      print('FirebaseAuthException message: ${e.message}');
      throw FirebaseErrorHandler.handleAuthError(e);
    } catch (e) {
      throw FirebaseErrorHandler.handleGenericError(e);
    }
  }
}
