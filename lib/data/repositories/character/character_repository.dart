// import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart'

import 'package:dio/dio.dart';
import 'package:eff_mobile_riverpod/domain/models/character_response/character_response.dart';
import 'package:eff_mobile_riverpod/utils/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'character_repository.g.dart';

class CharacterRepository {
  CharacterRepository({required this.client});
  final Dio client;

  Future<CharacterResponse> fetchCharacterFirst({required int page}) async {
    final uri = Uri(
        scheme: 'https',
        host: 'rickandmortyapi.com',
        path: 'api/character/',
        queryParameters: {
          'page': page.toString(),
        });

    print(uri.toString());
    final response = await client.getUri(uri);

    return CharacterResponse.fromJson(response.data);
  }
}

@riverpod
CharacterRepository characterRepository(Ref ref) => CharacterRepository(
      client: ref.watch(dioProvider),
    );

@riverpod
Future<CharacterResponse> fetchCharList(
  Ref ref, {
  required int page,
}) async {
  final charRepo = ref.watch(characterRepositoryProvider);
  return charRepo.fetchCharacterFirst(
    page: page,
  );
}
