void main() {
  // ---------- var ----------
  // مقدارش هر وقت بخواهیم قابل تغییر است
  var city = 'Tehran';
  city = 'Shiraz'; // مشکلی ندارد
  print('var: $city');

  // ---------- final ----------
  // فقط یک بار مقدار می‌گیرد، ولی مقدارش موقع اجرای برنامه تعیین می‌شود
  final DateTime now = DateTime.now();
  // now = DateTime.now(); // خطا! بعد از مقداردهی نمی‌شود عوضش کرد
  print('final: $now');

  // ---------- const ----------
  // فقط یک بار مقدار می‌گیرد و مقدارش باید از قبل (موقع نوشتن کد) مشخص باشد
  const double pi = 3.14;
  // const DateTime t = DateTime.now(); // خطا! مقدارش از قبل معلوم نیست
  print('const: $pi');

  // ---------- تفاوت روی لیست ----------
  final finalList = [1, 2, 3];
  finalList.add(4); // مجاز است: خود متغیر عوض نمی‌شود، فقط محتوای لیست
  print('final list: $finalList');

  const constList = [1, 2, 3];
  // constList.add(4); // خطا! لیست const کاملاً ثابت است
  print('const list: $constList');
}
