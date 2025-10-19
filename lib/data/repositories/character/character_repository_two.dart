import 'package:eff_mobile_riverpod/domain/models/character/character.dart';

abstract class CharacterRepositoryTwo {
  Future<List<Character>> getCharacters();
}
