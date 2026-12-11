import 'dart:io';

double readNumber(String label) {
  while (true) {
    stdout.write('$label: ');
    // ورودی به صورت رشته (String) گرفته می‌شود
    final text = (stdin.readLineSync()?.trim() ?? '').replaceAll(',', '.');
    // تبدیل رشته به عدد
    final number = double.tryParse(text);
    if (number != null && number >= 0) return number;
    print('لطفاً یک عدد معتبر وارد کنید.');
  }
}

void main() {
  final double price = readNumber('قیمت');

  double percent;
  while (true) {
    percent = readNumber('درصد تخفیف (0 تا 100)');
    if (percent <= 100) break;
    print('درصد باید بین 0 تا 100 باشد.');
  }

  final double discount = price * percent / 100;
  final double finalPrice = price - discount;

  print('\n--- فاکتور ---');
  print('قیمت اصلی: ${price.toStringAsFixed(2)}');
  print('مبلغ تخفیف: ${discount.toStringAsFixed(2)}');
  print('مبلغ نهایی: ${finalPrice.toStringAsFixed(2)}');
}
