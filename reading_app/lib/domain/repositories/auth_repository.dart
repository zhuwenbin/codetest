import 'package:reading_app/data/models/auth/change_password_request.dart';
import 'package:reading_app/data/models/auth/login_request.dart';
import 'package:reading_app/data/models/auth/login_response.dart';
import 'package:reading_app/data/models/auth/register_request.dart';
import 'package:reading_app/data/models/auth/reset_password_request.dart';
import 'package:reading_app/data/models/auth/verify_code_request.dart';
import 'package:reading_app/data/models/user_model.dart';

abstract class AuthRepository {
  Future<LoginResponse> login(LoginRequest request);
  
  Future<LoginResponse> register(RegisterRequest request);
  
  Future<void> sendVerifyCode(VerifyCodeRequest request);
  
  Future<void> resetPassword(ResetPasswordRequest request);
  
  Future<void> changePassword(ChangePasswordRequest request);
  
  Future<UserModel> getUserInfo();
  
  Future<void> logout();
}
