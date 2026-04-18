import 'package:reading_app/data/datasources/remote/auth_api_service.dart';
import 'package:reading_app/data/models/auth/change_password_request.dart';
import 'package:reading_app/data/models/auth/login_request.dart';
import 'package:reading_app/data/models/auth/login_response.dart';
import 'package:reading_app/data/models/auth/register_request.dart';
import 'package:reading_app/data/models/auth/reset_password_request.dart';
import 'package:reading_app/data/models/auth/verify_code_request.dart';
import 'package:reading_app/data/models/user_model.dart';
import 'package:reading_app/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService _apiService;

  AuthRepositoryImpl(this._apiService);

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    return await _apiService.login(request);
  }

  @override
  Future<LoginResponse> register(RegisterRequest request) async {
    return await _apiService.register(request);
  }

  @override
  Future<void> sendVerifyCode(VerifyCodeRequest request) async {
    return await _apiService.sendVerifyCode(request);
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    return await _apiService.resetPassword(request);
  }

  @override
  Future<void> changePassword(ChangePasswordRequest request) async {
    return await _apiService.changePassword(request);
  }

  @override
  Future<UserModel> getUserInfo() async {
    return await _apiService.getUserInfo();
  }

  @override
  Future<void> logout() async {
    return await _apiService.logout();
  }
}
