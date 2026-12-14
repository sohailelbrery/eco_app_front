import 'package:flutter/material.dart';

import '../../domain/entities/waste_category.dart';
import '../../data/repositories/total_waste_repository_impl.dart';

class TotalWasteController extends ChangeNotifier {
  TotalWasteController(this._repository);

  final TotalWasteRepositoryImpl _repository;

  bool loading = true;
  String? error;
  WasteSummary? summary;
  List<WasteCategory> categories = const [];
  List<WasteCategory> history = const [];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.fetchSummary(),
        _repository.fetchCategories(),
        _repository.fetchHistory(),
      ]);
      summary = results[0] as WasteSummary;
      categories = results[1] as List<WasteCategory>;
      history = results[2] as List<WasteCategory>;
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}

