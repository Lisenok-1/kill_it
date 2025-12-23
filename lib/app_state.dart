// app_state.dart

class AppProduct {
  final String id;
  final String name;
  final String subtitle;
  final String price;      // '399 ₽'
  final int priceValue;    // 399

  AppProduct({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.priceValue,
  });
}

class AppState {
  static final List<AppProduct> favorites = [];
  static final List<AppProduct> cart = [];
}
