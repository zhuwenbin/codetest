import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:reading_app/core/constants/app_constants.dart';
import 'package:reading_app/data/datasources/remote/auth_api_service.dart';
import 'package:reading_app/data/models/auth/change_password_request.dart';
import 'package:reading_app/data/models/auth/login_request.dart';
import 'package:reading_app/data/models/auth/login_response.dart';
import 'package:reading_app/data/models/auth/register_request.dart';
import 'package:reading_app/data/models/auth/reset_password_request.dart';
import 'package:reading_app/data/models/auth/verify_code_request.dart';
import 'package:reading_app/data/models/user_model.dart';
import 'package:reading_app/data/repositories/auth_repository_impl.dart';
import 'package:reading_app/domain/repositories/auth_repository.dart';
import 'common_providers.dart';

final authApiServiceProvider = Provider<AuthApiService>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthApiService(dioClient);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiService = ref.watch(authApiServiceProvider);
  return AuthRepositoryImpl(apiService);
});

final authStateProvider = StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthStateNotifier(repository);
});

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? token;
  final String? errorMessage;

  AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.token,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? token,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      token: token ?? this.token,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class AuthStateNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthStateNotifier(this._repository) : super(AuthState());

  Future<void> checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);
    
    if (token != null && token.isNotEmpty) {
      try {
        final user = await _repository.getUserInfo();
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          token: token,
        );
      } catch (e) {
        await _clearAuth();
      }
    } else {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
      );
    }
  }

  Future<void> login(String phone, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      final response = await _repository.login(LoginRequest(phone: phone, password: password));
      await _saveAuth(response);
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: response.user,
        token: response.token,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> register({
    required String phone,
    required String password,
    String? verifyCode,
    String? nickname,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      final response = await _repository.register(RegisterRequest(
        phone: phone,
        password: password,
        verifyCode: verifyCode,
        nickname: nickname,
      ));
      await _saveAuth(response);
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: response.user,
        token: response.token,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> sendVerifyCode(String phone, VerifyCodeType type) async {
    try {
      await _repository.sendVerifyCode(VerifyCodeRequest(
        phone: phone,
        type: type.value,
      ));
    } catch (e) {
      rethrow;
    }
  }

  Future<void> resetPassword({
    required String phone,
    required String verifyCode,
    required String newPassword,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      await _repository.resetPassword(ResetPasswordRequest(
        phone: phone,
        verifyCode: verifyCode,
        newPassword: newPassword,
      ));
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      await _repository.changePassword(ChangePasswordRequest(
        oldPassword: oldPassword,
        newPassword: newPassword,
      ));
      state = state.copyWith(
        status: AuthStatus.authenticated,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    try {
      await _repository.logout();
    } catch (e) {
      // Ignore logout API errors
    }
    await _clearAuth();
  }

  Future<void> _saveAuth(LoginResponse response) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.tokenKey, response.token);
    await prefs.setString(AppConstants.userKey, response.user.toJson().toString());
  }

  Future<void> _clearAuth() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove(AppConstants.userKey);
    state = AuthState(status: AuthStatus.unauthenticated);
  }

  void clearError() {
    if (state.status == AuthStatus.error) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        errorMessage: null,
      );
    }
  }
}

final verifyCodeCountdownProvider = StateNotifierProvider<VerifyCodeCountdownNotifier, int>((ref) {
  return VerifyCodeCountdownNotifier();
});

class VerifyCodeCountdownNotifier extends StateNotifier<int> {
  VerifyCodeCountdownNotifier() : super(0);

  Future<void> startCountdown({int seconds = 60}) async {
    state = seconds;
    for (int i = seconds - 1; i >= 0; i--) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      state = i;
    }
  }

  void reset() {
    state = 0;
  }

  bool get isCounting => state > 0;
}
