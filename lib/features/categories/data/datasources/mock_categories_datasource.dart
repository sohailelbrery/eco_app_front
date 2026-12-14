import '../../domain/entities/category_item.dart';
import 'categories_datasource.dart';

class MockCategoriesDataSource implements CategoriesDataSource {
  @override
  Future<List<CategoryItem>> fetchCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));

    return const [
      CategoryItem(id: 'plastic', title: 'Plastic', iconKey: 'plastic'),
      CategoryItem(id: 'glass', title: 'Glass', iconKey: 'glass'),
      CategoryItem(id: 'metal', title: 'Metal', iconKey: 'metal'),
      CategoryItem(id: 'wood', title: 'wood', iconKey: 'wood'),
      CategoryItem(id: 'paper', title: 'Paper', iconKey: 'paper'),
      CategoryItem(id: 'organics', title: 'Organics', iconKey: 'organics'),
    ];
  }
}
