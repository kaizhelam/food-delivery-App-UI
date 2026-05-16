import 'package:flutter/material.dart';

/// One step in the order lifecycle.
class OrderStage {
  const OrderStage(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
}

/// The ordered list of statuses the tracker walks through.
const kOrderStages = <OrderStage>[
  OrderStage(
    Icons.receipt_long_rounded,
    'Order confirmed',
    'We’ve received your order',
  ),
  OrderStage(
    Icons.soup_kitchen_rounded,
    'Preparing',
    'Chef is prepping fresh ingredients',
  ),
  OrderStage(
    Icons.local_fire_department_rounded,
    'Cooking',
    'Your food is on the heat',
  ),
  OrderStage(
    Icons.delivery_dining_rounded,
    'On the way',
    'Your rider is heading to you',
  ),
  OrderStage(
    Icons.celebration_rounded,
    'Delivered',
    'Enjoy your meal! 🍽️',
  ),
];
