import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/prayer_repository.dart';
import '../../domain/models/prayer_request_model.dart';

final prayerRepositoryProvider = Provider<PrayerRepository>((ref) {
  return PrayerRepository();
});

final selectedPrayerCategoryProvider = StateProvider<String>((ref) => 'All');

class PrayerRequestsNotifier extends StateNotifier<List<PrayerRequestModel>> {
  final PrayerRepository? _repository;

  PrayerRequestsNotifier([this._repository]) : super(_initialRequests) {
    if (_repository != null) {
      _loadPrayerRequests();
    }
  }

  static final List<PrayerRequestModel> _initialRequests = [
    PrayerRequestModel(
      id: 'pr_1',
      authorName: 'Sis. Grace Namubiru',
      isAnonymous: false,
      category: 'Healing',
      requestText:
          'Please pray for my mother who is undergoing surgery this Thursday. We stand on Jehovah Rapha for complete healing and restored strength.',
      prayedCount: 38,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      syncStatus: 'synced',
    ),
    PrayerRequestModel(
      id: 'pr_2',
      authorName: 'Anonymous Watchman',
      isAnonymous: true,
      category: 'Breakthrough',
      requestText:
          'Seeking God\'s divine direction and financial breakthrough for our family ministry project. May God open doors no man can shut.',
      prayedCount: 52,
      createdAt: DateTime.now().subtract(const Duration(hours: 7)),
      syncStatus: 'synced',
    ),
    PrayerRequestModel(
      id: 'pr_3',
      authorName: 'Bro. Emmanuel Kato',
      isAnonymous: false,
      category: 'Family',
      requestText:
          'Praying for complete restoration and unity in my marriage and spiritual growth for our young children.',
      prayedCount: 24,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      syncStatus: 'synced',
    ),
    PrayerRequestModel(
      id: 'pr_4',
      authorName: 'Pastor Joseph',
      isAnonymous: false,
      category: 'Ministry',
      requestText:
          'Interceding for the upcoming 4th Watch Evangelism Outreach in Kampala. Pray for salvation of souls and God\'s anointed power upon the speakers.',
      prayedCount: 79,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      syncStatus: 'synced',
    ),
    PrayerRequestModel(
      id: 'pr_5',
      authorName: 'Sis. Ruth',
      isAnonymous: false,
      category: 'Deliverance',
      requestText:
          'Praying for freedom from anxiety and fear. I declare the peace of God that surpasses all understanding over my mind and heart.',
      prayedCount: 41,
      createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 5)),
      syncStatus: 'synced',
    ),
  ];

  Future<void> _loadPrayerRequests() async {
    final repo = _repository;
    if (repo == null) return;
    final list = await repo.getPrayerRequests();
    if (list.isNotEmpty) {
      state = list;
    } else {
      for (final pr in _initialRequests) {
        await repo.createPrayerRequest(pr);
      }
    }
  }

  void togglePrayed(String id) {
    state = [
      for (final req in state)
        if (req.id == id)
          req.copyWith(
            hasUserPrayed: !req.hasUserPrayed,
            prayedCount: req.hasUserPrayed ? req.prayedCount - 1 : req.prayedCount + 1,
            syncStatus: 'pending',
          )
        else
          req,
    ];
    _repository?.togglePrayed(id);
  }

  void addPrayerRequest({
    required String authorName,
    required bool isAnonymous,
    required String category,
    required String requestText,
  }) {
    final newReq = PrayerRequestModel(
      id: 'pr_${DateTime.now().millisecondsSinceEpoch}',
      authorName: isAnonymous ? 'Anonymous Watchman' : authorName,
      isAnonymous: isAnonymous,
      category: category,
      requestText: requestText,
      prayedCount: 1,
      hasUserPrayed: true,
      createdAt: DateTime.now(),
      syncStatus: 'pending',
    );
    state = [newReq, ...state];
    _repository?.createPrayerRequest(newReq);
  }
}

final prayerRequestsProvider =
    StateNotifierProvider<PrayerRequestsNotifier, List<PrayerRequestModel>>((ref) {
  final repo = ref.watch(prayerRepositoryProvider);
  return PrayerRequestsNotifier(repo);
});

final prayerSearchQueryProvider = StateProvider<String>((ref) => '');

final filteredPrayerRequestsProvider = Provider<List<PrayerRequestModel>>((ref) {
  final category = ref.watch(selectedPrayerCategoryProvider);
  final query = ref.watch(prayerSearchQueryProvider).toLowerCase().trim();
  final requests = ref.watch(prayerRequestsProvider);

  return requests.where((req) {
    final matchesCategory = category == 'All' || req.category == category;
    final matchesQuery = query.isEmpty ||
        req.requestText.toLowerCase().contains(query) ||
        req.authorName.toLowerCase().contains(query) ||
        req.category.toLowerCase().contains(query);
    return matchesCategory && matchesQuery;
  }).toList();
});
