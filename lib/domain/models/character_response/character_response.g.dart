// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterResponse _$CharacterResponseFromJson(Map<String, dynamic> json) =>
    _CharacterResponse(
      results: (json['results'] as List<dynamic>)
          .map((e) => Character.fromJson(e as Map<String, dynamic>))
          .toList(),
      info: json['info'] as Map<String, dynamic>,
      errors: (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CharacterResponseToJson(_CharacterResponse instance) =>
    <String, dynamic>{
      'results': instance.results,
      'info': instance.info,
      'errors': instance.errors,
    };
