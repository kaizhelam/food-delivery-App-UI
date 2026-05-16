import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/checkout_screen.dart';
import '../state/cart.dart';
import '../theme.dart';
import 'glass.dart';
import 'pressable.dart';

/// Frosted circular cart button with a live count badge.
///
/// The badge springs in the first time an item lands and gives a quick
/// elastic "pop" every time the count grows — this is what the
/// fly-to-cart animation visually resolves into. Tapping it opens the
/// checkout sheet (or nudges the user if the cart is still empty).
class CartButton extends StatefulWidget {
  const CartButton({super.key});

  @override
  State<CartButton> createState() => _CartButtonState();
}

class _CartButtonState extends State<CartButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );

  int _prevCount = 0;

  @override
  void initState() {
    super.initState();
    _prevCount = context.read<CartModel>().itemCount;
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  void _openCart() {
    final cart = context.read<CartModel>();
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.card,
            content: Text('Your cart is empty — add a dish first 🍽️'),
            duration: Duration(milliseconds: 1500),
          ),
        );
      return;
    }
    Navigator.of(context).push(CheckoutScreen.route());
  }

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartModel>().itemCount;

    // A higher count than last build means something just landed in the
    // cart — fire the elastic pop one frame later (never during build).
    if (count != _prevCount) {
      if (count > _prevCount) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _pop.forward(from: 0);
        });
      }
      _prevCount = count;
    }

    return Pressable(
      onTap: _openCart,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned.fill(
              child: GlassPanel(
                radius: 100,
                child: Center(
                  child: Icon(Icons.shopping_bag_rounded, size: 20),
                ),
              ),
            ),
            if (count > 0)
              Positioned(
                top: -5,
                right: -5,
                child: AnimatedBuilder(
                  animation: _pop,
                  builder: (context, child) {
                    // Elastic overshoot on every increment.
                    final pop = Curves.elasticOut.transform(_pop.value);
                    final scale = 0.6 + 0.4 * pop + 0.18 * (1 - _pop.value);
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: _Badge(count: count),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 21, minHeight: 21),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        shape: count > 9 ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: count > 9 ? BorderRadius.circular(100) : null,
        gradient: const LinearGradient(
          colors: [AppColors.accent, AppColors.accentAlt],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: const TextStyle(
          fontSize: 13,
          height: 1,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}
