import 'package:cached_network_image/cached_network_image.dart';
import 'package:eff_mobile_riverpod/data/repositories/character/character_repository.dart';
import 'package:eff_mobile_riverpod/ui/favorites/widgets/favorites_screen.dart';
import 'package:eff_mobile_riverpod/utils/favorites_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomeScreen> {
  static const pageSize = 20;
  static const totalResultsFallback = 826;
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final favProvider = ref.watch(favoritesListNotifierProvider);
    final asyncValue = ref.watch(fetchCharListProvider(page: 1));
    final totalResults =
        asyncValue.value?.info['count'] ?? totalResultsFallback;
    Widget activePage = ListView.builder(
      itemCount: totalResults,
      itemBuilder: (context, index) {
        final page = index ~/ pageSize + 1;
        final indexInPage = index % pageSize;
        final responseAsync = ref.watch(fetchCharListProvider(page: page));

        return responseAsync.when(
          data: (response) {
            if (indexInPage >= response.results.length) {
              print('index problem');
              return null;
            }
            final character = response.results[indexInPage];
            final isFavorite = favProvider.any(
                (favItem) => favItem.id == character.id && favItem.isFavorite);
            // final isFavorite = favProvider.contains(character);
            return ListTile(
              leading: Text(character.name),
              title: CachedNetworkImage(
                imageUrl: character.image,
                fadeInCurve: Curves.easeInCirc,
              ),
              subtitle: GestureDetector(
                onTap: !isFavorite
                    ? () {
                        ref.read(favoritesListNotifierProvider.notifier)
                          ..addFavorite(character)
                          ..toggleFavorite(character.name);
                      }
                    : () {
                        ref
                            .read(favoritesListNotifierProvider.notifier)
                            .removeFavorite(character.name);
                      },
                child: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border,
                  size: 48,
                  color: isFavorite ? Colors.red : Colors.black54,
                ),
              ),
            );
          },
          error: (error, stackTrace) {
            print(error.toString());
            print(stackTrace.toString());
            return null;
          },
          loading: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
    if (currentPageIndex == 1) {
      activePage = const FavoritesScreen();
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parser'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: activePage,
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (value) {
          setState(() {
            currentPageIndex = value;
          });
        },
        indicatorColor: Colors.amber,
        selectedIndex: currentPageIndex,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
