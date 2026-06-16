/// Parses price strings like "250 EGP", "$ 99.50", "1,200 EGP" into a double.
/// Falls back to 0.0 if nothing numeric is found.
double parsePriceString(String price) {
  final cleaned = price.replaceAll(',', '');
  final match = RegExp(r'[\d]+(\.\d+)?').firstMatch(cleaned);
  if (match == null) return 0.0;
  return double.tryParse(match.group(0)!) ?? 0.0;
}
