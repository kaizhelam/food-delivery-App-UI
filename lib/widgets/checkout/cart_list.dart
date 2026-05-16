import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/food.dart';
import '../../state/cart.dart';
import 'cart_tile.dart';

/// The scrollable list of cart rows. Each row slides in from the right,
/// staggered off the shared [stagger] animation.
class CartList extends StatelessWidget {
  const CartList({super.key, required this.stagger});

  final Animation<double> stagger;

  @override
  Widget build(BuildContext context) {
    final entries = context.watch<CartModel>().quantities.entries.toList();
    return ListView.separated(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: entries.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final food = kMenu.firstWhere((f) => f.id == entries[i].key);
        return _StaggeredRow(
          animation: stagger,
          index: i,
          count: entries.length,
          child: CartTile(food: food, qty: entries[i].value),
        );
      },
    );
  }
}

class _StaggeredRow extends StatelessWidget {
  const _StaggeredRow({
    required this.animation,
    required this.index,
    required this.count,
    required this.child,
  });

  final Animation<double> animation;
  final int index;
  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = (index / math.max(1, count)) * 0.6;
    final anim = CurvedAnimation(
      parent: animation,
      curve: Interval(
        start,
        (start + 0.45).clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      ),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (_, child) => Opacity(
        opacity: anim.value,
        child: Transform.translate(
          offset: Offset(40 * (1 - anim.value), 0),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
