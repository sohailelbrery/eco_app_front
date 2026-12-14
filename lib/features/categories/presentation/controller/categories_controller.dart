import 'package:flutter/foundation.dart';
import '../../domain/entities/category_item.dart';
import '../../domain/repositories/categories_repository.dart';

class CategoriesController extends ChangeNotifier {
  final CategoriesRepository repo;

  CategoriesController(this.repo);

  bool loading = false;
  String? error;
  List<CategoryItem> items = const [];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      items = await repo.getCategories();
    } catch (e) {
      error = e.toString();
      items = const [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
