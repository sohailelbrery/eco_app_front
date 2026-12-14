class WasteCategory {
  const WasteCategory({
    required this.name,
    required this.kg,
    this.income = 0,
  });

  final String name;
  final double kg;
  final double income;
}

class WasteSummary {
  const WasteSummary({
    required this.totalKg,
    required this.income,
    required this.co2,
    required this.highlightTitle,
  });

  final double totalKg;
  final double income;
  final double co2;
  final String highlightTitle;
}

