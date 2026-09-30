const _groupSeparator = '.';

String formatNumber(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(_groupSeparator);
    }
  }
  return buffer.toString();
}

String formatRupiah(int value) => 'Rp ${formatNumber(value)}';
