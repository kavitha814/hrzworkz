import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quick_link_model.dart';

// The Provider Definition
final quickLinksNotifierProvider =
    AsyncNotifierProvider<QuickLinksNotifier, List<QuickLinkItemModel>>(
      () => QuickLinksNotifier(),
    );

class QuickLinksNotifier extends AsyncNotifier<List<QuickLinkItemModel>> {
  static const _storageKey = 'selected_quick_link_ids_v2';

  @override
  Future<List<QuickLinkItemModel>> build() async {
    // 1. Load from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final List<String>? savedIds = prefs.getStringList(_storageKey);

    // 2. If no saved data, return default
    if (savedIds == null || savedIds.isEmpty) {
      return _getLinksFromIds(QuickLinksData.defaultIds);
    }

    // 3. Return hydrated list
    return _getLinksFromIds(savedIds);
  }

  // --- Actions ---

  Future<void> updateLinks(List<QuickLinkItemModel> newLinks) async {
    // Optimistic update
    state = AsyncData(newLinks);

    // Persist
    final prefs = await SharedPreferences.getInstance();
    final ids = newLinks.map((e) => e.id).toList();
    await prefs.setStringList(_storageKey, ids);
  }

  Future<void> resetToDefault() async {
    final defaultLinks = _getLinksFromIds(QuickLinksData.defaultIds);
    await updateLinks(defaultLinks);
  }

  // --- Helpers ---

  List<QuickLinkItemModel> _getLinksFromIds(List<String> ids) {
    return ids.map((id) {
      return QuickLinksData.allLinks.firstWhere(
        (element) => element.id == id,
        orElse: () => QuickLinksData.allLinks.first,
      );
    }).toList();
  }
}
