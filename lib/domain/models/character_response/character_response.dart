import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../character/character.dart';

part 'character_response.freezed.dart';
part 'character_response.g.dart';

@freezed
sealed class CharacterResponse with _$CharacterResponse {
  factory CharacterResponse({
    required List<Character> results,
    required Map<String, dynamic> info,
    @Default([]) List<String> errors,
  }) = _CharacterResponse;

  factory CharacterResponse.fromJson(Map<String, dynamic> json) =>
      _$CharacterResponseFromJson(json);
}

extension CharacterResponseX on CharacterResponse {
  bool get isEmpty => !hasResults();

  bool hasResults() => results.isNotEmpty;

  bool hasErrors() => errors.isNotEmpty;
}
