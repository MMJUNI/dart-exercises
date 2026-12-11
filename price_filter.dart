// قیمت‌های بالاتر از حد مشخص را برمی‌گرداند
List<double> pricesAboveLimit(List<double> prices, double limit) {
  final List<double> result = [];
  for (final price in prices) {
    if (price > limit) {
      result.add(price);
    }
  }
  return result;
}

// مجموع لیست قیمت‌ها را حساب می‌کند
double sumOf(List<double> prices) {
  double sum = 0;
  for (final price in prices) {
    sum += price;
  }
  return sum;
}

void main() {
  final List<double> prices = [50000, 120000, 80000, 250000, 30000, 150000];
  const double limit = 100000;

  final expensive = pricesAboveLimit(prices, limit);

  print('همه قیمت‌ها: $prices');
  print('قیمت‌های بالاتر از $limit: $expensive');
  print('مجموع آن‌ها: ${sumOf(expensive)}');
}
