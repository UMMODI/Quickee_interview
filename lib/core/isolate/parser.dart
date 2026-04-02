import 'dart:convert';

List<double> parseLargeJson(String jsonStr) {
  final decoded = jsonDecode(jsonStr) as List;

  return decoded
      .map<double>((e) => (e['price'] as num).toDouble())
      .toList();
}