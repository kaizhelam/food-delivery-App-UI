import 'package:flutter/material.dart';

/// Which hand-painted 3D illustration represents the dish.
enum FoodKind {
  burger,
  pizza,
  ramen,
  sushi,
  salad,
  taco,
  donut,
  steak,
  pancakes,
  gelato,
}

/// A single ingredient shown as a chip in the order details.
class Ingredient {
  const Ingredient(this.emoji, this.label);
  final String emoji;
  final String label;
}

/// A single dish on the menu.
class Food {
  const Food({
    required this.id,
    required this.name,
    required this.tagline,
    required this.emoji,
    required this.kind,
    required this.price,
    required this.rating,
    required this.minutes,
    required this.calories,
    required this.colorA,
    required this.colorB,
    required this.about,
    required this.ingredients,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.reviews = 120,
    this.spicy = 1,
    this.hot = true,
  });

  final String id;
  final String name;
  final String tagline;

  /// Fallback glyph (used by tiny cart thumbnails).
  final String emoji;

  /// Selects the painted 3D dish art.
  final FoodKind kind;
  final double price;
  final double rating;
  final int minutes;
  final int calories;

  /// Plate gradient colours — also drive the ambient glow per dish.
  final Color colorA;
  final Color colorB;

  /// Long-form chef description shown on the detail screen.
  final String about;

  /// Hero ingredients, rendered as emoji chips.
  final List<Ingredient> ingredients;

  /// Macro breakdown in grams — drives the nutrition ring + bars.
  final int protein;
  final int carbs;
  final int fat;

  /// Number of ratings (shown next to the star score).
  final int reviews;

  /// 0–3 chilli heat level shown as flame icons.
  final int spicy;

  /// Whether the dish is served hot (shows a "Served hot" badge).
  final bool hot;
}

/// Demo menu — no network assets required, fully hand-painted plating.
const List<Food> kMenu = [
  Food(
    id: 'wagyu-burger',
    name: 'Wagyu Smash',
    tagline: 'Double patty · aged cheddar · brioche',
    emoji: '🍔',
    kind: FoodKind.burger,
    price: 14.90,
    rating: 4.9,
    reviews: 2140,
    minutes: 18,
    calories: 780,
    protein: 42,
    carbs: 49,
    fat: 38,
    spicy: 1,
    colorA: Color(0xFFFF8A3D),
    colorB: Color(0xFFFF3D6E),
    about:
        'Two thin-smashed A5 wagyu patties seared on cast iron for that '
        'lacquered crust, blanketed in aged cheddar and stacked on a '
        'butter-toasted brioche bun with house pickles and smoky aioli.',
    ingredients: [
      Ingredient('🥩', 'Wagyu'),
      Ingredient('🧀', 'Aged cheddar'),
      Ingredient('🥬', 'Lettuce'),
      Ingredient('🍅', 'Tomato'),
      Ingredient('🥒', 'Pickles'),
      Ingredient('🍞', 'Brioche'),
    ],
  ),
  Food(
    id: 'truffle-pizza',
    name: 'Truffle Fire',
    tagline: 'Black truffle · mozzarella · honey',
    emoji: '🍕',
    kind: FoodKind.pizza,
    price: 17.50,
    rating: 4.8,
    reviews: 1680,
    minutes: 22,
    calories: 910,
    protein: 33,
    carbs: 96,
    fat: 41,
    spicy: 0,
    colorA: Color(0xFFFFC93D),
    colorB: Color(0xFFFF6A2C),
    about:
        'Naples-style sourdough fired at 480°C for a blistered, airy '
        'cornicione, finished with shaved black truffle, fior di latte '
        'mozzarella and a thread of wildflower honey.',
    ingredients: [
      Ingredient('🍄', 'Black truffle'),
      Ingredient('🧀', 'Mozzarella'),
      Ingredient('🍯', 'Wild honey'),
      Ingredient('🌿', 'Basil'),
      Ingredient('🫒', 'Olive oil'),
    ],
  ),
  Food(
    id: 'tonkotsu-ramen',
    name: 'Tonkotsu Ramen',
    tagline: '12-hour broth · chashu · ajitama',
    emoji: '🍜',
    kind: FoodKind.ramen,
    price: 13.20,
    rating: 5.0,
    reviews: 3025,
    minutes: 15,
    calories: 640,
    protein: 38,
    carbs: 62,
    fat: 24,
    spicy: 2,
    colorA: Color(0xFFFF5E62),
    colorB: Color(0xFFB14AED),
    about:
        'A 12-hour pork-bone broth simmered to a silken, collagen-rich '
        'finish, with springy alkaline noodles, melt-in-mouth chashu, a '
        'jammy ajitama egg, nori and fresh scallions.',
    ingredients: [
      Ingredient('🍜', 'Noodles'),
      Ingredient('🥚', 'Ajitama'),
      Ingredient('🥓', 'Chashu'),
      Ingredient('🧅', 'Scallion'),
      Ingredient('🌿', 'Nori'),
    ],
  ),
  Food(
    id: 'omakase-sushi',
    name: 'Omakase Set',
    tagline: 'Chef selection · 8 pieces · wasabi',
    emoji: '🍣',
    kind: FoodKind.sushi,
    price: 24.00,
    rating: 4.9,
    reviews: 980,
    minutes: 25,
    calories: 520,
    protein: 36,
    carbs: 58,
    fat: 14,
    spicy: 0,
    colorA: Color(0xFF36D1DC),
    colorB: Color(0xFF5B86E5),
    about:
        'Eight pieces of the chef’s daily selection — line-caught nigiri '
        'over warm seasoned rice, brushed with house nikiri soy and '
        'served with fresh wasabi and pickled ginger.',
    ingredients: [
      Ingredient('🐟', 'Salmon'),
      Ingredient('🍤', 'Shrimp'),
      Ingredient('🍚', 'Sushi rice'),
      Ingredient('🌿', 'Wasabi'),
      Ingredient('🫚', 'Ginger'),
    ],
    hot: false,
  ),
  Food(
    id: 'garden-bowl',
    name: 'Garden Bowl',
    tagline: 'Avocado · quinoa · citrus dressing',
    emoji: '🥗',
    kind: FoodKind.salad,
    price: 11.40,
    rating: 4.7,
    reviews: 740,
    minutes: 10,
    calories: 430,
    protein: 18,
    carbs: 44,
    fat: 21,
    spicy: 0,
    colorA: Color(0xFF4ADE80),
    colorB: Color(0xFF14B8A6),
    about:
        'A bright, cold-pressed bowl of tri-colour quinoa, ripe avocado, '
        'heirloom cherry tomatoes, toasted seeds and baby greens, tossed '
        'in a zesty citrus-miso dressing.',
    ingredients: [
      Ingredient('🥑', 'Avocado'),
      Ingredient('🥗', 'Quinoa'),
      Ingredient('🍅', 'Tomato'),
      Ingredient('🌱', 'Greens'),
      Ingredient('🍋', 'Citrus'),
    ],
    hot: false,
  ),
  Food(
    id: 'carne-taco',
    name: 'Carne Asada Tacos',
    tagline: 'Charred steak · pico · lime crema',
    emoji: '🌮',
    kind: FoodKind.taco,
    price: 12.60,
    rating: 4.8,
    reviews: 1320,
    minutes: 14,
    calories: 560,
    protein: 31,
    carbs: 47,
    fat: 26,
    spicy: 2,
    colorA: Color(0xFFFFB347),
    colorB: Color(0xFFFF5E3A),
    about:
        'Mesquite-grilled carne asada chopped fine, piled into a warm '
        'corn tortilla with fresh pico de gallo, coriander, a squeeze of '
        'lime and a drizzle of cooling jalapeño-lime crema.',
    ingredients: [
      Ingredient('🥩', 'Carne asada'),
      Ingredient('🌽', 'Corn tortilla'),
      Ingredient('🍅', 'Pico'),
      Ingredient('🧅', 'Onion'),
      Ingredient('🌶️', 'Jalapeño'),
      Ingredient('🍋', 'Lime'),
    ],
  ),
  Food(
    id: 'glazed-donut',
    name: 'Strawberry Glaze',
    tagline: 'Brioche dough · berry glaze · sprinkles',
    emoji: '🍩',
    kind: FoodKind.donut,
    price: 6.50,
    rating: 4.9,
    reviews: 2610,
    minutes: 8,
    calories: 410,
    protein: 6,
    carbs: 53,
    fat: 19,
    spicy: 0,
    colorA: Color(0xFFFF77A9),
    colorB: Color(0xFFB14AED),
    about:
        'A cloud-soft brioche-style ring proofed overnight, fried golden '
        'and dipped in a glossy fresh-strawberry glaze, finished with a '
        'shower of rainbow sprinkles.',
    ingredients: [
      Ingredient('🍓', 'Strawberry'),
      Ingredient('🍯', 'Glaze'),
      Ingredient('🌈', 'Sprinkles'),
      Ingredient('🧈', 'Butter dough'),
    ],
    hot: false,
  ),
  Food(
    id: 'ribeye-steak',
    name: 'Reserve Ribeye',
    tagline: 'Dry-aged · herb butter · rosemary',
    emoji: '🥩',
    kind: FoodKind.steak,
    price: 32.00,
    rating: 5.0,
    reviews: 870,
    minutes: 28,
    calories: 890,
    protein: 64,
    carbs: 8,
    fat: 58,
    spicy: 0,
    colorA: Color(0xFFE0703C),
    colorB: Color(0xFF8E2D1A),
    about:
        'A 45-day dry-aged ribeye seared over binchōtan to a perfect '
        'medium-rare, rested and crowned with melting rosemary–garlic '
        'herb butter and a crack of smoked Maldon salt.',
    ingredients: [
      Ingredient('🥩', 'Dry-aged beef'),
      Ingredient('🧈', 'Herb butter'),
      Ingredient('🌿', 'Rosemary'),
      Ingredient('🧄', 'Garlic'),
      Ingredient('🧂', 'Maldon salt'),
    ],
  ),
  Food(
    id: 'stack-pancakes',
    name: 'Buttermilk Stack',
    tagline: 'Fluffy stack · maple · berries',
    emoji: '🥞',
    kind: FoodKind.pancakes,
    price: 10.80,
    rating: 4.8,
    reviews: 1990,
    minutes: 12,
    calories: 620,
    protein: 14,
    carbs: 88,
    fat: 22,
    spicy: 0,
    colorA: Color(0xFFF2B450),
    colorB: Color(0xFFC77A2E),
    about:
        'A towering stack of ricotta-buttermilk pancakes, griddled to a '
        'lacy gold, layered with a melting pat of butter, fresh berries '
        'and a slow cascade of warm maple syrup.',
    ingredients: [
      Ingredient('🥞', 'Buttermilk'),
      Ingredient('🧈', 'Butter'),
      Ingredient('🍁', 'Maple syrup'),
      Ingredient('🫐', 'Blueberry'),
      Ingredient('🍓', 'Strawberry'),
    ],
    hot: true,
  ),
  Food(
    id: 'gelato-tower',
    name: 'Gelato Tower',
    tagline: 'Triple scoop · waffle cone · cherry',
    emoji: '🍦',
    kind: FoodKind.gelato,
    price: 8.40,
    rating: 4.7,
    reviews: 1450,
    minutes: 6,
    calories: 480,
    protein: 8,
    carbs: 61,
    fat: 23,
    spicy: 0,
    colorA: Color(0xFFFF9EC4),
    colorB: Color(0xFF8E6AF0),
    about:
        'Three scoops of small-batch gelato — strawberry, pistachio and '
        'Madagascar vanilla — balanced on a crisp hand-rolled waffle '
        'cone and topped with an Amarena cherry.',
    ingredients: [
      Ingredient('🍓', 'Strawberry'),
      Ingredient('🥧', 'Pistachio'),
      Ingredient('🍦', 'Vanilla'),
      Ingredient('🍒', 'Amarena cherry'),
      Ingredient('🧇', 'Waffle cone'),
    ],
    hot: false,
  ),
];
