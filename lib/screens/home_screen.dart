import 'package:flutter/material.dart';
import 'package:mini_app/theme.dart';
import 'package:mini_app/widgets/common/app_background.dart';
import 'package:mini_app/widgets/common/entrance.dart';
import 'package:mini_app/widgets/home/carousel_dots.dart';
import 'package:mini_app/widgets/home/chef_picks_header.dart';
import 'package:mini_app/widgets/home/food_carousel.dart';
import 'package:mini_app/widgets/home/home_header.dart';

import '../models/food.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final _controller = PageController(viewportFraction: 0.78);

  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    _intro.dispose();
    super.dispose();
  }

  void _openDetail(Food food) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 560),
        reverseTransitionDuration: const Duration(milliseconds: 440),
        pageBuilder: (_, _, _) => DetailScreen(food: food),
        transitionsBuilder: (_, anim, _, child) {
          final curved = CurvedAnimation(
            parent: anim,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.05),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AppBackground(colors: [Color(0xFF140E1C), AppColors.bg]),
          SafeArea(
            child: Column(
              children: [
                Entrance(start: 0.0, animation: _intro, child: HomeHeader()),
                Entrance(
                  animation: _intro,
                  start: 0.18,
                  child: ChefPicksHeader(),
                ),
                Expanded(
                  child: Entrance(
                    animation: _intro,
                    start: 0.36,
                    child: FoodCarousel(
                      controller: _controller,
                      onSelect: _openDetail,
                    ),
                  ),
                ),
                Entrance(
                  animation: _intro,
                  start: 0.58,
                  child: CarouselDots(
                    controller: _controller,
                    count: kMenu.length,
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
