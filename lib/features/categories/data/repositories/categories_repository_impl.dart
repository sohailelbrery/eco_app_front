import '../../domain/entities/category_item.dart';
import '../../domain/repositories/categories_repository.dart';
import '../datasources/categories_datasource.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesDataSource ds;

  CategoriesRepositoryImpl(this.ds);

  @override
  Future<List<CategoryItem>> getCategories() => ds.fetchCategories();
}
