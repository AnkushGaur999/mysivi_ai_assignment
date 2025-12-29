// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  name: json['name'] as String,
  isOnline: json['isOnline'] as bool,
  lastMessage: json['lastMessage'] as String,
  lastSeen: DateTime.parse(json['lastSeen'] as String),
  uncount: (json['uncount'] as num).toInt(),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'isOnline': instance.isOnline,
      'lastMessage': instance.lastMessage,
      'lastSeen': instance.lastSeen.toIso8601String(),
      'uncount': instance.uncount,
    };
