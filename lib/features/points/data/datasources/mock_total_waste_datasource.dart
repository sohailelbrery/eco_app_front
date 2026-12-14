import '../../domain/entities/waste_category.dart';

class MockTotalWasteDataSource {
  const MockTotalWasteDataSource();

  Future<WasteSummary> fetchSummary() async {
    return const WasteSummary(
      totalKg: 4,
      income: 12.50,
      co2: 20,
      highlightTitle: 'Plastic saved',
    );
  }

  Future<List<WasteCategory>> fetchCategories() async {
    return const [
      WasteCategory(name: 'Plastic', kg: 1),
      WasteCategory(name: 'Glass', kg: 0),
      WasteCategory(name: 'Metal', kg: 2),
      WasteCategory(name: 'wood', kg: 1),
      WasteCategory(name: 'Paper', kg: 1),
    ];
  }

  Future<List<WasteCategory>> fetchHistory() async {
    return const [
      WasteCategory(name: 'Plastic', kg: 1, income: 2.50),
      WasteCategory(name: 'Glass', kg: 0, income: 0),
      WasteCategory(name: 'Metal', kg: 2, income: 6.00),
      WasteCategory(name: 'wood', kg: 1, income: 2.00),
      WasteCategory(name: 'Paper', kg: 1, income: 2.00),
    ];
  }
}

