import 'package:reading_app/data/datasources/remote/dio_client.dart';
import 'package:reading_app/data/models/api_response.dart';
import 'package:reading_app/data/models/auth/change_password_request.dart';
import 'package:reading_app/data/models/auth/login_request.dart';
import 'package:reading_app/data/models/auth/login_response.dart';
import 'package:reading_app/data/models/auth/register_request.dart';
import 'package:reading_app/data/models/auth/reset_password_request.dart';
import 'package:reading_app/data/models/auth/verify_code_request.dart';
import 'package:reading_app/data/models/user_model.dart';

class AuthApiService {
  final DioClient _dioClient;

  AuthApiService(this._dioClient);

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dioClient.post(
      '/api/auth/login',
      data: request.toJson(),
    );
    
    final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data,
      (json) => json as Map<String, dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return LoginResponse.fromJson(apiResponse.data!);
    }
    throw Exception(apiResponse.message);
  }

  Future<LoginResponse> register(RegisterRequest request) async {
    final response = await _dioClient.post(
      '/api/auth/register',
      data: request.toJson(),
    );
    
    final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data,
      (json) => json as Map<String, dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return LoginResponse.fromJson(apiResponse.data!);
    }
    throw Exception(apiResponse.message);
  }

  Future<void> sendVerifyCode(VerifyCodeRequest request) async {
    final response = await _dioClient.post(
      '/api/auth/send-code',
      data: request.toJson(),
    );
    
    final apiResponse = ApiResponse<dynamic>.fromJson(
      response.data,
      (json) => json,
    );
    
    if (!apiResponse.isSuccess) {
      throw Exception(apiResponse.message);
    }
  }

  Future<void> resetPassword(ResetPasswordRequest request) async {
    final response = await _dioClient.post(
      '/api/auth/reset-password',
      data: request.toJson(),
    );
    
    final apiResponse = ApiResponse<dynamic>.fromJson(
      response.data,
      (json) => json,
    );
    
    if (!apiResponse.isSuccess) {
      throw Exception(apiResponse.message);
    }
  }

  Future<void> changePassword(ChangePasswordRequest request) async {
    final response = await _dioClient.post(
      '/api/auth/change-password',
      data: request.toJson(),
    );
    
    final apiResponse = ApiResponse<dynamic>.fromJson(
      response.data,
      (json) => json,
    );
    
    if (!apiResponse.isSuccess) {
      throw Exception(apiResponse.message);
    }
  }

  Future<UserModel> getUserInfo() async {
    final response = await _dioClient.get('/api/auth/me');
    
    final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data,
      (json) => json as Map<String, dynamic>,
    );
    
    if (apiResponse.isSuccess && apiResponse.data != null) {
      return UserModel.fromJson(apiResponse.data!);
    }
    throw Exception(apiResponse.message);
  }

  Future<void> logout() async {
    final response = await _dioClient.post('/api/auth/logout');
    
    final apiResponse = ApiResponse<dynamic>.fromJson(
      response.data,
      (json) => json,
    );
    
    if (!apiResponse.isSuccess) {
      throw Exception(apiResponse.message);
    }
  }
}
