import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  void login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      emit(AuthError(message: "رجاءً املأ جميع الحقول"));
      return;
    }

    emit(AuthLoading());

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: username.trim(),
        password: password.trim(),
      );
      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      String errorMessage = "حدث خطأ ما، حاول مجدداً";
      
      if (e.code == 'user-not-found') {
        errorMessage = "هذا الحساب غير موجود";
      } else if (e.code == 'wrong-password') {
        errorMessage = "كلمة المرور خاطئة";
      } else if (e.code == 'invalid-email') {
        errorMessage = "صيغة البريد الإلكتروني غير صحيحة";
      }
      
      emit(AuthError(message: errorMessage));
    } catch (e) {
      emit(AuthError(message: "عذراً، حدث خطأ في الاتصال"));
    }
  }
}