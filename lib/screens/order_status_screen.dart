import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/placed_order.dart';
import '../theme.dart';
import '../widgets/order/order_bottom_button.dart';
import '../widgets/order/order_stages.dart';
import '../widgets/order/order_status_hero.dart';
import '../widgets/order/order_summary_card.dart';
import '../widgets/order/order_timeline.dart';
import '../widgets/order/order_top_bar.dart';

export '../models/placed_order.dart' show PlacedOrder;

/// Live, auto-advancing order tracker shown right after checkout.
class OrderStatusScreen extends StatefulWidget {
  const OrderStatusScreen({super.key, required this.order});

  final PlacedOrder order;

  static Route<void> route(PlacedOrder order) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 520),
      pageBuilder: (_, _, _) => OrderStatusScreen(order: order),
      transitionsBuilder: (_, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.06),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen>
    with TickerProviderStateMixin {
  // Fills the connector below the active node over its dwell time.
  late final AnimationController _fill = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  int _stage = 0;
  Timer? _timer;

  // Dwell before advancing out of stages 0..3.
  static const _dwellMs = [2600, 3200, 3400, 3600];

  @override
  void initState() {
    super.initState();
    _scheduleNext();
  }

  void _scheduleNext() {
    if (_stage >= kOrderStages.length - 1) return;
    _fill
      ..duration = Duration(milliseconds: _dwellMs[_stage])
      ..forward(from: 0);
    _timer = Timer(Duration(milliseconds: _dwellMs[_stage]), () {
      if (!mounted) return;
      setState(() => _stage++);
      _scheduleNext();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fill.dispose();
    super.dispose();
  }

  bool get _delivered => _stage >= kOrderStages.length - 1;

  double get _overall {
    final seg = _fill.isAnimating || _fill.isCompleted ? _fill.value : 0.0;
    return ((_stage + (_delivered ? 0 : seg)) / (kOrderStages.length - 1))
        .clamp(0.0, 1.0);
  }

  int get _remainingMin {
    if (_delivered) return 0;
    return math.max(1, (widget.order.etaMinutes * (1 - _overall)).ceil());
  }

  void _exit() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            OrderTopBar(onClose: _exit),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OrderStatusHero(
                      stageIndex: _stage,
                      stage: kOrderStages[_stage],
                      delivered: _delivered,
                      remainingMin: _remainingMin,
                    ),
                    const SizedBox(height: 28),
                    OrderTimeline(stage: _stage, fill: _fill),
                    const SizedBox(height: 24),
                    OrderSummaryCard(order: widget.order),
                  ],
                ),
              ),
            ),
            OrderBottomButton(delivered: _delivered, onTap: _exit),
          ],
        ),
      ),
    );
  }
}
