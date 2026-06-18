class TPricingCalculator {
  // calculat price based on tax and shipping cost
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = TPricingCalculator.getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    double shippingCost = TPricingCalculator.getShippingCost(location);

    double totalPrice = productPrice + taxAmount + shippingCost;
    return totalPrice;
  }

  // calculate shipping cost
  static String calculateShippingCost(double productPrice, String location) {
    double shippingCost = TPricingCalculator.getShippingCost(location);

    // return shipping cost as string with 2 decimal places
    return shippingCost.toStringAsFixed(2);
  }

  static String calculateTax(double productPrice, String location) {
    double taxRate = TPricingCalculator.getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;

    // return tax amount as string with 2 decimal places
    return taxAmount.toStringAsFixed(2);
  }

  static double getTaxRateForLocation(String location) {
    switch (location.toLowerCase()) {
      case 'jakarta':
        return 0.1; // 10% tax
      case 'bandung':
        return 0.08; // 8% tax
      case 'surabaya':
        return 0.09; // 9% tax
      default:
        return 0.05; // default tax rate
    }
  }

  static double getShippingCost(String location) {
    switch (location.toLowerCase()) {
      case 'jakarta':
        return 5000; // shipping cost in IDR
      case 'bandung':
        return 7000; // shipping cost in IDR
      case 'surabaya':
        return 6000; // shipping cost in IDR
      default:
        return 8000; // default shipping cost in IDR
    }
  }

  //sum cart values and return total price
  // static double calculateCartTotal(CartModel cart) {
  //   return cart.items
  //       .map((e) => e.price)
  //       .fold(
  //         0,
  //         (previousPrice, currentPrice) => previousPrice + (currentPrice ?? 0),
  //       );
  // }
}
