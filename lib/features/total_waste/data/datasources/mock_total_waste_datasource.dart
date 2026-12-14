import '../../domain/entities/waste_category.dart';
import '../../domain/entities/waste_summary.dart';
import 'total_waste_datasource.dart';

class MockTotalWasteDataSource implements TotalWasteDataSource {
  @override
  Future<WasteSummary> fetchSummary() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return const WasteSummary(
      totalKg: 4,
      highlightTitle: 'Plastic saved',
      income: 12.50,
      co2: 20,
    );
  }

  @override
  Future<List<WasteCategory>> fetchCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return const [
      WasteCategory(id: 'plastic', name: 'Plastic', kg: 1, income: 2.50),
      WasteCategory(id: 'glass', name: 'Glass', kg: 0, income: 0.00),
      WasteCategory(id: 'metal', name: 'Metal', kg: 2, income: 6.10),
      WasteCategory(id: 'wood', name: 'wood', kg: 1, income: 1.20),
      WasteCategory(id: 'paper', name: 'Paper', kg: 1, income: 2.70),
    ];
  }

  @override
  Future<List<WasteCategory>> fetchRecycledHistory() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return const [
      WasteCategory(id: 'plastic_1', name: 'Plastic', kg: 5, income: 12.50),
      WasteCategory(id: 'glass_1', name: 'Glass', kg: 7, income: 7.25),
      WasteCategory(id: 'metal_1', name: 'metall', kg: 10, income: 15.50),
      WasteCategory(id: 'paper_1', name: 'Paper', kg: 3, income: 1.75),
      WasteCategory(id: 'plastic_2', name: 'Plastic', kg: 2, income: 7.20),
    ];
  }
}
