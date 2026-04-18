import 'package:json_annotation/json_annotation.dart';

part 'register_request.g.dart';

@JsonSerializable()
class RegisterRequest {
  final String phone;
  final String password;
  final String? verifyCode;
  final String? nickname;

  RegisterRequest({
    required this.phone,
    required this.password,
    this.verifyCode,
    this.nickname,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}
