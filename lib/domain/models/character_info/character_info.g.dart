// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterBasic _$CharacterBasicFromJson(Map<String, dynamic> json) =>
    _CharacterBasic(
      count: (json['count'] as num).toInt(),
      pages: (json['pages'] as num).toInt(),
      next: json['next'] as String,
      prev: json['prev'] as String,
    );

Map<String, dynamic> _$CharacterBasicToJson(_CharacterBasic instance) =>
    <String, dynamic>{
      'count': instance.count,
      'pages': instance.pages,
      'next': instance.next,
      'prev': instance.prev,
    };
