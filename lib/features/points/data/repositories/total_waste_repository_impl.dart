import '../../domain/entities/waste_category.dart';
import '../datasources/mock_total_waste_datasource.dart';

class TotalWasteRepositoryImpl {
  const TotalWasteRepositoryImpl(this._dataSource);

  final MockTotalWasteDataSource _dataSource;

  Future<WasteSummary> fetchSummary() => _dataSource.fetchSummary();

  Future<List<WasteCategory>> fetchCategories() => _dataSource.fetchCategories();

  Future<List<WasteCategory>> fetchHistory() => _dataSource.fetchHistory();
}

