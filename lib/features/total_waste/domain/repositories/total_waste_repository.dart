import '../entities/waste_category.dart';
import '../entities/waste_summary.dart';

abstract class TotalWasteRepository {
  Future<WasteSummary> getSummary();
  Future<List<WasteCategory>> getCategories();
  Future<List<WasteCategory>> getRecycledHistory(); // for Rank page list
}
