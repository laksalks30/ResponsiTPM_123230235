import 'package:flutter/material.dart';

import '../storage/favorite_storage.dart';
import 'detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: FavoriteStorage.listenable(),
      builder: (context, _, __) {
        final favorites = FavoriteStorage.all();
        favorites.sort(
          (a, b) => (a['name']?.toString() ?? '').compareTo(
            b['name']?.toString() ?? '',
          ),
        );

        if (favorites.isEmpty) {
          return const Center(child: Text('Belum ada favorit.'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: favorites.length,
          separatorBuilder: (_, __) => const Divider(height: 24),
          itemBuilder: (context, index) {
            final meal = favorites[index];
            final id = meal['id']?.toString() ?? '';
            final name = meal['name']?.toString() ?? '';
            final area = meal['area']?.toString() ?? '-';
            final thumbUrl = meal['thumbUrl']?.toString() ?? '';

            return ListTile(
              contentPadding: EdgeInsets.zero,
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  thumbUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(name),
              subtitle: Text(area),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => FavoriteStorage.remove(id),
              ),
              onTap: id.isEmpty
                  ? null
                  : () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DetailPage(mealId: id),
                        ),
                      );
                    },
            );
          },
        );
      },
    );
  }
}
