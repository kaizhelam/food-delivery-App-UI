import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../state/cart.dart';
import '../theme.dart';
import '../widgets/checkout/cart_list.dart';
import '../widgets/checkout/checkout_header.dart';
import '../widgets/checkout/delivery_card.dart';
import '../widgets/checkout/order_success_overlay.dart';
import '../widgets/checkout/place_order_button.dart';
import '../widgets/checkout/summary_line.dart';
import 'order_status_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  /// Slide-up modal route used by the floating cart button.
  static Route<void> route() {
    return PageRouteBuilder(
      opaque: false,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 480),
      reverseTransitionDuration: const Duration(milliseconds: 360),
      pageBuilder: (_, _, _) => const CheckoutScreen(),
      transitionsBuilder: (_, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen>
    with TickerProviderStateMixin {
  late final AnimationController _stagger = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();

  late final AnimationController _success = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  bool _placing = false;

  @override
  void dispose() {
    _stagger.dispose();
    _success.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    setState(() => _placing = true);
    await _success.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    // Snapshot the order before clearing the cart so the tracking
    // screen keeps its own immutable copy.
    final cart = context.read<CartModel>();
    final lines = cart.quantities.entries.map((e) {
      final food = kMenu.firstWhere((f) => f.id == e.key);
      return (food: food, qty: e.value);
    }).toList();
    final order = PlacedOrder(
      lines: lines,
      subtotal: cart.subtotal,
      delivery: cart.deliveryFee,
      total: cart.total,
      etaMinutes: lines.isEmpty
          ? 20
          : lines.map((l) => l.food.minutes).reduce(math.max) + 12,
    );
    cart.clear();
    Navigator.of(context).pushReplacement(OrderStatusScreen.route(order));
  }

  int _eta(CartModel cart) {
    final entries = cart.quantities.entries;
    if (entries.isEmpty) return 0;
    return entries
        .map((e) => kMenu.firstWhere((f) => f.id == e.key).minutes)
        .reduce(math.max);
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              decoration: const BoxDecoration(
                color: AppColors.bgElevated,
                borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 44,
                          height: 5,
                          decoration: BoxDecoration(
                            color: AppColors.inkSoft.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CheckoutHeader(
                        itemCount: cart.itemCount,
                        etaMinutes: _eta(cart),
                        onClose: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: 16),
                      const DeliveryCard(),
                      const SizedBox(height: 18),
                      Flexible(child: CartList(stagger: _stagger)),
                      const SizedBox(height: 18),
                      SummaryLine(label: 'Subtotal', value: cart.subtotal),
                      const SizedBox(height: 8),
                      SummaryLine(label: 'Delivery', value: cart.deliveryFee),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Divider(color: Colors.white12, height: 1),
                      ),
                      SummaryLine(
                        label: 'Total',
                        value: cart.total,
                        emphasize: true,
                      ),
                      const SizedBox(height: 18),
                      PlaceOrderButton(
                        placing: _placing,
                        onTap: _placeOrder,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_placing) OrderSuccessOverlay(animation: _success),
        ],
      ),
    );
  }
}
