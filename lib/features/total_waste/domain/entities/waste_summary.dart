class WasteSummary {
  final double totalKg;
  final String highlightTitle; // e.g. "Plastic saved"
  final double income;
  final double co2; // optional

  const WasteSummary({
    required this.totalKg,
    required this.highlightTitle,
    required this.income,
    required this.co2,
  });
}
