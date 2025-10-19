import 'package:cached_network_image/cached_network_image.dart';
import 'package:eff_mobile_riverpod/utils/favorites_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesListNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        actionsPadding: const EdgeInsets.all(8),
        actions: [
          ElevatedButton(
            onPressed: () {
              ref.read(favoritesListNotifierProvider.notifier).sortFavorites();
            },
            child: const Text('Sort by name'),
          ),
          const SizedBox(
            width: 12,
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(favoritesListNotifierProvider.notifier).sortReversed();
            },
            child: const Text('Reverse'),
          ),
        ],
        title: const Text('Favorites'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: favorites.isEmpty
            ? const TextFallback()
            : ListView.builder(
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text(
                      favorites[index].name,
                      style: const TextStyle(fontSize: 24),
                    ),
                    title: CachedNetworkImage(
                      imageUrl: favorites[index].image,
                      placeholder: (context, url) =>
                          const CircularProgressIndicator(),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                    subtitle: GestureDetector(
                      onTap: () {
                        ref
                            .read(favoritesListNotifierProvider.notifier)
                            .removeFavorite(favorites[index].name);
                      },
                      child: const Icon(
                        Icons.favorite_rounded,
                        size: 48,
                        color: Colors.red,
                      ),
                    ),
                  );
                }),
      ),
    );
  }
}

class TextFallback extends StatelessWidget {
  const TextFallback({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('You have no favorite characters yet, please add some'),
    );
  }
}
