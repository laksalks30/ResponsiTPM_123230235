import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_models.dart';
import '../services/meal_api.dart';
import '../storage/favorite_storage.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.mealId});

  final String mealId;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<MealDetail?> _detailFuture;

  @override
  void initState() {
    super.initState();
    _detailFuture = MealApi.fetchMealDetail(widget.mealId);
  }

  Future<void> _openSource(String url) async {
    if (url.isEmpty) {
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return;
    }
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: ValueListenableBuilder(
        valueListenable: FavoriteStorage.listenable(),
        builder: (context, _, __) {
          return FutureBuilder<MealDetail?>(
            future: _detailFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError || snapshot.data == null) {
                return const Center(child: Text('Gagal memuat detail.'));
              }

              final detail = snapshot.data!;
              final isFavorite = FavoriteStorage.isFavorite(detail.id);

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        detail.thumbUrl,
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            detail.name,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : null,
                          ),
                          onPressed: () {
                            FavoriteStorage.toggle(detail.toFavoriteMap());
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Kategori: ${detail.category}'),
                    Text('Negara: ${detail.area}'),
                    const SizedBox(height: 16),
                    Text(
                      'Instruksi',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(detail.instructions),
                    const SizedBox(height: 16),
                    Text(
                      'Sumber',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(detail.source.isEmpty ? '-' : detail.source),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: detail.source.isEmpty
                            ? null
                            : () => _openSource(detail.source),
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Open Source'),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
