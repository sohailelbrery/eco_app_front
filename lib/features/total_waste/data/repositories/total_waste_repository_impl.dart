import '../../domain/entities/waste_category.dart';
import '../../domain/entities/waste_summary.dart';
import '../../domain/repositories/total_waste_repository.dart';
import '../datasources/total_waste_datasource.dart';

class TotalWasteRepositoryImpl implements TotalWasteRepository {
  final TotalWasteDataSource ds;
  const TotalWasteRepositoryImpl(this.ds);

  @override
  Future<List<WasteCategory>> getCategories() => ds.fetchCategories();

  @override
  Future<List<WasteCategory>> getRecycledHistory() => ds.fetchRecycledHistory();

  @override
  Future<WasteSummary> getSummary() => ds.fetchSummary();
}
