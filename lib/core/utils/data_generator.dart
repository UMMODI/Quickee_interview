import 'dart:convert';
import 'dart:math';

String generateLargeJson() {
  final random = Random();

  final data = List.generate(50000, (index) {
    return {
      "price": 1000 + random.nextInt(500),
      "time": index,
    };
  });

  return jsonEncode(data);
}