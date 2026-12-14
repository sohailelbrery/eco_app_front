import '../../domain/entities/waste_category.dart';
import '../../domain/entities/waste_summary.dart';

abstract class TotalWasteDataSource {
  Future<WasteSummary> fetchSummary();
  Future<List<WasteCategory>> fetchCategories();
  Future<List<WasteCategory>> fetchRecycledHistory();
}
