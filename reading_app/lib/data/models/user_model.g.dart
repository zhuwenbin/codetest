// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  username: json['username'] as String,
  nickname: json['nickname'] as String,
  avatar: json['avatar'] as String,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  vipLevel: (json['vipLevel'] as num).toInt(),
  vipExpireTime: json['vipExpireTime'] == null
      ? null
      : DateTime.parse(json['vipExpireTime'] as String),
  coin: (json['coin'] as num).toInt(),
  balance: (json['balance'] as num).toInt(),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'nickname': instance.nickname,
  'avatar': instance.avatar,
  'email': instance.email,
  'phone': instance.phone,
  'vipLevel': instance.vipLevel,
  'vipExpireTime': instance.vipExpireTime?.toIso8601String(),
  'coin': instance.coin,
  'balance': instance.balance,
};
