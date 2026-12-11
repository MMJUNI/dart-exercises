void main() {
  // ساخت لیست خرید
  final List<String> items = ['milk', 'bread', 'eggs', 'cheese'];
  print('لیست اولیه: $items');

  // حذف یک مورد
  items.remove('bread');
  print('بعد از حذف bread: $items');

  // اضافه کردن یک مورد
  items.add('apple');
  print('بعد از اضافه کردن apple: $items');

  // تعداد نهایی
  print('تعداد نهایی: ${items.length}');
}
