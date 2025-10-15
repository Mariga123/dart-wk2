
// Online Shopping Cart System

void main() {
  // List of item prices
  List<double> itemPrices = [121.5, 81.0, 215.0, 51.5, 310.0];

  print("Original item prices: $itemPrices");

  // ✅ Anonymous function to filter out items below $10
  var filteredItems = itemPrices.where((price) => price >= 10).toList();
  print("Filtered items (>= \$10): $filteredItems");

  // ✅ Higher-order function for applying discount
  List<double> discountedPrices = applyDiscount(filteredItems, (price) {
    double discountPercent = 0.10; // 10% discount
    return price - (price * discountPercent);
  });

  print("Prices after 10% discount: $discountedPrices");

  // ✅ Calculate total (with optional tax)
  double totalWithTax = calculateTotal(discountedPrices, taxRate: 0.08); // 8% tax
  print("Total after tax: \$${totalWithTax.toStringAsFixed(2)}");

  // ✅ Apply recursive factorial discount
  int itemCount = discountedPrices.length;
  int factorialDiscount = calculateFactorialDiscount(itemCount);

  double finalPrice =
      totalWithTax - (totalWithTax * (factorialDiscount / 100));

  print("Factorial discount (${itemCount}! = $factorialDiscount%) applied.");
  print("🎉 Final Total Price: \$${finalPrice.toStringAsFixed(2)}");
}

// ✅ Standard Function: Calculate total with optional tax
double calculateTotal(List<double> prices, {double taxRate = 0.0}) {
  double subtotal = prices.reduce((a, b) => a + b);
  double tax = subtotal * taxRate;
  return subtotal + tax;
}

// ✅ Higher-Order Function: Apply discount using a function
List<double> applyDiscount(List<double> prices, double Function(double) discountFunction) {
  return prices.map(discountFunction).toList();
}

// ✅ Recursive Function: Calculate factorial-based discount
int calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}
