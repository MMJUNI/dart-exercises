// تابعی که یک «شمارنده» برمی‌گرداند.
// متغیر count بیرون از تابع داخلی است، برای همین بین فراخوانی‌ها حفظ می‌شود.
int Function() createCounter() {
  int count = 0;
  return () {
    count++;
    return count;
  };
}

void main() {
  final counter = createCounter();

  print(counter()); // 1
  print(counter()); // 2
  print(counter()); // 3

  // یک شمارنده‌ی دیگر جدا از اولی است و از ۱ شروع می‌کند
  final another = createCounter();
  print(another()); // 1
  print(counter()); // 4
}
