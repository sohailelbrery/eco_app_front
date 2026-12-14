import '../../domain/entities/category_item.dart';

abstract class CategoriesDataSource {
  Future<List<CategoryItem>> fetchCategories();
}
