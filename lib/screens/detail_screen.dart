import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../state/cart.dart';
import '../widgets/detail/detail_info_panel.dart';
import '../widgets/detail/detail_top_bar.dart';
import '../widgets/detail/dish_hero.dart';
import '../widgets/detail/dish_tinted_background.dart';
import '../widgets/fly_to_cart.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.food});

  final Food food;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with TickerProviderStateMixin {
  // Drives the staggered entrance of the info panel.
  late final AnimationController _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  )..forward();

  // Locates the dish (fly source) and the cart icon (fly target).
  final _dishKey = GlobalKey();
  final _cartKey = GlobalKey();

  int _qty = 1;
  bool _justAdded = false;

  @override
  void dispose() {
    _enter.dispose();
    super.dispose();
  }

  void _addToCart() {
    final food = widget.food;
    HapticFeedback.mediumImpact();
    flyToCart(
      context: context,
      sourceKey: _dishKey,
      cartKey: _cartKey,
      food: food,
      onArrive: () {
        context.read<CartModel>().add(food, _qty);
        HapticFeedback.lightImpact();
      },
    );
    setState(() => _justAdded = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _justAdded = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    return Scaffold(
      body: Stack(
        children: [
          DishTintedBackground(food: food),
          SafeArea(
            // Bottom inset is handled inside the add-to-cart bar so the
            // panel colour runs to the screen edge (no seam under it).
            bottom: false,
            child: Column(
              children: [
                DetailTopBar(
                  cartKey: _cartKey,
                  onBack: () => Navigator.of(context).pop(),
                ),
                DishHero(dishKey: _dishKey, food: food),
                Expanded(
                  child: DetailInfoPanel(
                    food: food,
                    entrance: _enter,
                    qty: _qty,
                    onQty: (v) => setState(() => _qty = v),
                    justAdded: _justAdded,
                    onAdd: _addToCart,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
