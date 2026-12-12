class MyAppFunctions {
  // "64900.00" -> "64.900 RSD"
  static String formatPrice(String price) {
    final value = double.tryParse(price) ?? 0;
    final digits = value.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return "${buffer.toString()} RSD";
  }
}
