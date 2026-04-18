import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reading_app/core/theme/app_theme.dart';
import 'package:reading_app/core/utils/validator.dart';
import 'package:reading_app/data/models/auth/verify_code_request.dart';
import 'package:reading_app/presentation/providers/auth_providers.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _verifyCodeController = TextEditingController();
  final _nicknameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final Map<String, bool> _fieldErrors = {};
  final Map<String, String?> _fieldErrorTexts = {};

  @override
  void dispose() {
    _phoneController.dispose();
    _verifyCodeController.dispose();
    _nicknameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final isLoading = authState.status == AuthStatus.loading;

    ref.listen<AuthState>(authStateProvider, (previous, next) {
      if (next.status == AuthStatus.authenticated) {
        if (mounted) {
          context.go('/home');
        }
      } else if (next.status == AuthStatus.error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.errorMessage ?? '注册失败'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: Color(0xFF2D2D2D),
              size: 18,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildRegisterForm(),
                  const SizedBox(height: 32),
                  _buildRegisterButton(isLoading),
                  const SizedBox(height: 48),
                  _buildLoginLink(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Stack(
      children: [
        Positioned(
          top: -50,
          right: -80,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFFFF7043).withValues(alpha: 0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -100,
          left: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.primaryColor.withValues(alpha: 0.12),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '创建账号',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D2D2D),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '注册成为会员，开启阅读新体验',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF888888),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildPhoneField(),
          const SizedBox(height: 16),
          _buildVerifyCodeField(),
          const SizedBox(height: 16),
          _buildNicknameField(),
          const SizedBox(height: 16),
          _buildPasswordField(),
          const SizedBox(height: 16),
          _buildConfirmPasswordField(),
        ],
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: (_fieldErrors['phone'] ?? false)
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 11,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              prefixIcon: Container(
                padding: const EdgeInsets.all(14),
                child: Icon(
                  Icons.phone_android,
                  color: (_fieldErrors['phone'] ?? false)
                      ? Colors.red
                      : AppTheme.textSecondary,
                ),
              ),
              hintText: '请输入手机号',
              hintStyle: const TextStyle(
                color: Color(0xFFCCCCCC),
              ),
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: AppTheme.primaryColor,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF2D2D2D),
            ),
            onChanged: (value) {
              setState(() {
                _fieldErrors['phone'] = false;
                _fieldErrorTexts['phone'] = null;
              });
            },
            validator: (value) {
              final error = Validator.getPhoneError(value);
              if (error != null) {
                setState(() {
                  _fieldErrors['phone'] = true;
                  _fieldErrorTexts['phone'] = error;
                });
              }
              return error;
            },
          ),
        ),
        if (_fieldErrorTexts['phone'] != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _fieldErrorTexts['phone']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildVerifyCodeField() {
    final countdown = ref.watch(verifyCodeCountdownProvider);
    final canSendCode = countdown == 0 && Validator.isValidPhone(_phoneController.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: (_fieldErrors['verifyCode'] ?? false)
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _verifyCodeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Container(
                      padding: const EdgeInsets.all(14),
                      child: Icon(
                        Icons.sms_outlined,
                        color: (_fieldErrors['verifyCode'] ?? false)
                            ? Colors.red
                            : AppTheme.textSecondary,
                      ),
                    ),
                    hintText: '请输入验证码',
                    hintStyle: const TextStyle(
                      color: Color(0xFFCCCCCC),
                    ),
                    counterText: '',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: AppTheme.primaryColor,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF2D2D2D),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _fieldErrors['verifyCode'] = false;
                      _fieldErrorTexts['verifyCode'] = null;
                    });
                  },
                  validator: (value) {
                    final error = Validator.getVerifyCodeError(value);
                    if (error != null) {
                      setState(() {
                        _fieldErrors['verifyCode'] = true;
                        _fieldErrorTexts['verifyCode'] = error;
                      });
                    }
                    return error;
                  },
                ),
              ),
              GestureDetector(
                onTap: canSendCode
                    ? () async {
                        try {
                          await ref.read(authStateProvider.notifier).sendVerifyCode(
                                _phoneController.text,
                                VerifyCodeType.register,
                              );
                          ref.read(verifyCodeCountdownProvider.notifier).startCountdown();
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('验证码已发送'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(e.toString()),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        }
                      }
                    : null,
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  margin: const EdgeInsets.only(left: 12),
                  decoration: BoxDecoration(
                    gradient: canSendCode
                        ? LinearGradient(
                            colors: [
                              AppTheme.primaryColor,
                              const Color(0xFFFF7043),
                            ],
                          )
                        : null,
                    color: canSendCode ? null : const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      countdown > 0 ? '${countdown}s' : '获取验证码',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: canSendCode ? Colors.white : AppTheme.textHint,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_fieldErrorTexts['verifyCode'] != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _fieldErrorTexts['verifyCode']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNicknameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: (_fieldErrors['nickname'] ?? false)
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: TextFormField(
            controller: _nicknameController,
            keyboardType: TextInputType.text,
            maxLength: 20,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              prefixIcon: Container(
                padding: const EdgeInsets.all(14),
                child: Icon(
                  Icons.person_outline,
                  color: (_fieldErrors['nickname'] ?? false)
                      ? Colors.red
                      : AppTheme.textSecondary,
                ),
              ),
              hintText: '请输入昵称（选填）',
              hintStyle: const TextStyle(
                color: Color(0xFFCCCCCC),
              ),
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: AppTheme.primaryColor,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF2D2D2D),
            ),
            onChanged: (value) {
              setState(() {
                _fieldErrors['nickname'] = false;
                _fieldErrorTexts['nickname'] = null;
              });
            },
            validator: (value) {
              if (value != null && value.isNotEmpty) {
                final error = Validator.getNicknameError(value);
                if (error != null) {
                  setState(() {
                    _fieldErrors['nickname'] = true;
                    _fieldErrorTexts['nickname'] = error;
                  });
                }
                return error;
              }
              return null;
            },
          ),
        ),
        if (_fieldErrorTexts['nickname'] != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _fieldErrorTexts['nickname']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: (_fieldErrors['password'] ?? false)
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              prefixIcon: Container(
                padding: const EdgeInsets.all(14),
                child: Icon(
                  Icons.lock_outline,
                  color: (_fieldErrors['password'] ?? false)
                      ? Colors.red
                      : AppTheme.textSecondary,
                ),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  child: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: AppTheme.textHint,
                  ),
                ),
              ),
              hintText: '请设置密码（6-20位）',
              hintStyle: const TextStyle(
                color: Color(0xFFCCCCCC),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: AppTheme.primaryColor,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF2D2D2D),
            ),
            onChanged: (value) {
              setState(() {
                _fieldErrors['password'] = false;
                _fieldErrorTexts['password'] = null;
              });
            },
            validator: (value) {
              final error = Validator.getPasswordError(value);
              if (error != null) {
                setState(() {
                  _fieldErrors['password'] = true;
                  _fieldErrorTexts['password'] = error;
                });
              }
              return error;
            },
          ),
        ),
        if (_fieldErrorTexts['password'] != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _fieldErrorTexts['password']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: (_fieldErrors['confirmPassword'] ?? false)
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.1),
                      blurRadius: 10,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: TextFormField(
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              prefixIcon: Container(
                padding: const EdgeInsets.all(14),
                child: Icon(
                  Icons.lock_outline,
                  color: (_fieldErrors['confirmPassword'] ?? false)
                      ? Colors.red
                      : AppTheme.textSecondary,
                ),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  child: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: AppTheme.textHint,
                  ),
                ),
              ),
              hintText: '请确认密码',
              hintStyle: const TextStyle(
                color: Color(0xFFCCCCCC),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: AppTheme.primaryColor,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF2D2D2D),
            ),
            onChanged: (value) {
              setState(() {
                _fieldErrors['confirmPassword'] = false;
                _fieldErrorTexts['confirmPassword'] = null;
              });
            },
            validator: (value) {
              final error = Validator.getConfirmPasswordError(
                _passwordController.text,
                value,
              );
              if (error != null) {
                setState(() {
                  _fieldErrors['confirmPassword'] = true;
                  _fieldErrorTexts['confirmPassword'] = error;
                });
              }
              return error;
            },
          ),
        ),
        if (_fieldErrorTexts['confirmPassword'] != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _fieldErrorTexts['confirmPassword']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRegisterButton(bool isLoading) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            const Color(0xFFFF7043),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.35),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading
            ? null
            : () {
                if (_formKey.currentState!.validate()) {
                  ref.read(authStateProvider.notifier).register(
                        phone: _phoneController.text,
                        password: _passwordController.text,
                        verifyCode: _verifyCodeController.text.isNotEmpty
                            ? _verifyCodeController.text
                            : null,
                        nickname: _nicknameController.text.isNotEmpty
                            ? _nicknameController.text
                            : null,
                      );
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                '注册',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '已有账号？',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF888888),
          ),
        ),
        GestureDetector(
          onTap: () {
            context.go('/login');
          },
          child: Text(
            ' 立即登录',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
