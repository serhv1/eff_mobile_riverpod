import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_info.freezed.dart';
part 'character_info.g.dart';

@freezed
abstract class CharacterInfo with _$CharacterInfo {
  factory CharacterInfo({
    required int count,
    required int pages,
    required String next,
    required String prev,
  }) = _CharacterBasic;

  factory CharacterInfo.fromJson(Map<String, dynamic> json) =>
      _$CharacterInfoFromJson(json);
}
