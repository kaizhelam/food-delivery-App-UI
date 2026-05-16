import 'food.dart';

/// Immutable snapshot of what was ordered — captured at checkout time
/// before the cart is cleared, so the tracking screen has its own copy.
class PlacedOrder {
  const PlacedOrder({
    required this.lines,
    required this.subtotal,
    required this.delivery,
    required this.total,
    required this.etaMinutes,
  });

  final List<({Food food, int qty})> lines;
  final double subtotal;
  final double delivery;
  final double total;
  final int etaMinutes;
}
