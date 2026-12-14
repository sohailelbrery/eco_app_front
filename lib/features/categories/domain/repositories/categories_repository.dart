import '../entities/category_item.dart';

abstract class CategoriesRepository {
  Future<List<CategoryItem>> getCategories();
}
