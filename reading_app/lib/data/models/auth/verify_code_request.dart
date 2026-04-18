import 'package:json_annotation/json_annotation.dart';

part 'verify_code_request.g.dart';

@JsonSerializable()
class VerifyCodeRequest {
  final String phone;
  final String type;

  VerifyCodeRequest({
    required this.phone,
    required this.type,
  });

  factory VerifyCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyCodeRequestToJson(this);
}

enum VerifyCodeType {
  register,
  resetPassword,
  changePhone,
}

extension VerifyCodeTypeExtension on VerifyCodeType {
  String get value {
    switch (this) {
      case VerifyCodeType.register:
        return 'register';
      case VerifyCodeType.resetPassword:
        return 'reset_password';
      case VerifyCodeType.changePhone:
        return 'change_phone';
    }
  }
}
