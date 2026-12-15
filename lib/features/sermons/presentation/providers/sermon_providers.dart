import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/sermon_repository.dart';
import '../../domain/models/sermon_model.dart';

final sermonRepositoryProvider = Provider<SermonRepository>((ref) {
  return SermonRepository();
});

final selectedSermonCategoryProvider = StateProvider<String>((ref) => 'All');
final sermonSearchQueryProvider = StateProvider<String>((ref) => '');

final allSermonsProvider = Provider<List<Sermon>>((ref) {
  final repo = ref.watch(sermonRepositoryProvider);
  return repo.getSermons();
});

final featuredSermonProvider = Provider<Sermon?>((ref) {
  final sermons = ref.watch(allSermonsProvider);
  return sermons.firstWhere((s) => s.isFeatured, orElse: () => sermons.first);
});

final filteredSermonsProvider = Provider<List<Sermon>>((ref) {
  final sermons = ref.watch(allSermonsProvider);
  final category = ref.watch(selectedSermonCategoryProvider);
  final query = ref.watch(sermonSearchQueryProvider).toLowerCase().trim();

  return sermons.where((sermon) {
    final matchesCategory = (category == 'All' || sermon.category == category);
    final matchesSearch = query.isEmpty ||
        sermon.title.toLowerCase().contains(query) ||
        sermon.pastor.toLowerCase().contains(query) ||
        sermon.series.toLowerCase().contains(query) ||
        sermon.category.toLowerCase().contains(query);

    return matchesCategory && matchesSearch;
  }).toList();
});
