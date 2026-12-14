import 'package:flutter/material.dart';

import '../../domain/entities/waste_category.dart';
import '../../domain/entities/waste_summary.dart';
import '../../domain/repositories/total_waste_repository.dart';

class TotalWasteController extends ChangeNotifier {
  final TotalWasteRepository repo;
  TotalWasteController(this.repo);

  static const Duration _minimumLoadingTime = Duration(milliseconds: 1100);

  bool loading = true;
  String? error;

  WasteSummary? summary;
  List<WasteCategory> categories = [];
  List<WasteCategory> history = [];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();

    final startedAt = DateTime.now();

    try {
      summary = await repo.getSummary();
      categories = await repo.getCategories();
      history = await repo.getRecycledHistory();
    } catch (e) {
      error = e.toString();
    } finally {
      final elapsed = DateTime.now().difference(startedAt);
      final remaining = _minimumLoadingTime - elapsed;
      if (remaining > Duration.zero) {
        await Future<void>.delayed(remaining);
      }

      loading = false;
      notifyListeners();
    }
  }
}
