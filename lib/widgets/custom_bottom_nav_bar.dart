import 'package:flutter/material.dart';

class NavItem {
  final IconData icon;
  final String label;

  const NavItem({required this.icon, required this.label});
}

class CustomBottomNavBar extends StatelessWidget {
  final List<NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: Container(
          height: 68,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final barWidth = constraints.maxWidth;
              final itemWidth = barWidth / items.length;
              const pillWidth = 64.0;
              const pillHeight = 48.0;

              return Stack(
                alignment: Alignment.center,
                children: [
                  /// Sliding pill indicator — stays inside the bar,
                  /// slides left/right behind the selected item.
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 320),
                    curve: Curves.easeOutCubic,
                    left: itemWidth * selectedIndex +
                        (itemWidth / 2) -
                        (pillWidth / 2),
                    top: (68 - pillHeight) / 2,
                    child: Container(
                      width: pillWidth,
                      height: pillHeight,
                      decoration: BoxDecoration(
                        color: const Color(0xff5B6FE0).withOpacity(.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  /// Tappable row of items
                  Row(
                    children: List.generate(items.length, (index) {
                      final isSelected = index == selectedIndex;
                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => onTap(index),
                          child: SizedBox(
                            height: 68,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                /// Icon scales up + changes color when selected —
                                /// stays in place, no vertical movement.
                                TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 320),
                                  curve: Curves.easeOutBack,
                                  tween: Tween<double>(
                                    begin: 1.0,
                                    end: isSelected ? 1.15 : 1.0,
                                  ),
                                  builder: (context, scale, child) {
                                    return Transform.scale(
                                      scale: scale,
                                      child: child,
                                    );
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    child: Icon(
                                      items[index].icon,
                                      color: isSelected
                                          ? const Color(0xff5B6FE0)
                                          : Colors.grey.shade400,
                                      size: isSelected ? 22 : 20,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 3),

                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? const Color(0xff5B6FE0)
                                        : Colors.grey.shade400,
                                  ),
                                  child: Text(items[index].label),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}