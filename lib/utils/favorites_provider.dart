import 'package:eff_mobile_riverpod/domain/models/character/character.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'favorites_provider.g.dart';

@riverpod
class FavoritesListNotifier extends _$FavoritesListNotifier {
  @override
  List<Character> build() => const [];
  static const charInfoKey = '';
  final SharedPreferencesAsync _asyncPrefs = SharedPreferencesAsync();

  void toggleFavorite(String itemId) {
    state = state.map((character) {
      if (character.name == itemId) {
        return Character(
          id: character.id,
          name: character.name,
          isFavorite: character.isFavorite,
          image: character.image,
        );
      }
      return character;
    }).toList();
  }

  void addFavorite(Character character) {
    final newFavorite = Character(
      id: character.id,
      name: character.name,
      image: character.image,
      isFavorite: true,
    );
    if (state.contains(newFavorite)) {
      return;
    }
    state = [newFavorite, ...state];
  }

  void removeFavorite(String nameId) {
    state = [
      for (final character in state)
        if (character.name != nameId) character
    ];
  }

  void sortFavorites() {
    state.sort(
      (a, b) => a.name.compareTo(b.name),
    );
    state = [...state];
  }

  void sortReversed() {
    state = [...state.reversed];
  }
}
