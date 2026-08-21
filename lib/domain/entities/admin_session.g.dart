// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminSession _$AdminSessionFromJson(Map<String, dynamic> json) =>
    _AdminSession(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      user: AdminUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdminSessionToJson(_AdminSession instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'user': instance.user,
    };
