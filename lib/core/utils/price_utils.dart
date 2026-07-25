class PriceUtils {
  const PriceUtils._();

  static int extractAmount(String price) {
    final RegExpMatch? match = RegExp(r'\d+').firstMatch(price);
    return int.tryParse(match?.group(0) ?? '') ?? 0;
  }

  static String formatEgp(int amount) {
    return '$amount جنيه';
  }
}
