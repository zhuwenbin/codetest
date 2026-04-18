import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String id;
  final String username;
  final String nickname;
  final String avatar;
  final String? email;
  final String? phone;
  final int vipLevel;
  final DateTime? vipExpireTime;
  final int coin;
  final int balance;

  UserModel({
    required this.id,
    required this.username,
    required this.nickname,
    required this.avatar,
    this.email,
    this.phone,
    required this.vipLevel,
    this.vipExpireTime,
    required this.coin,
    required this.balance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
