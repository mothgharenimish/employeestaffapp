import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:flutter/material.dart';

class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key});

  // 🔸 Dummy data for design purposes only — replace with real values later
  static const List<_ActivityItem> _activities = [
    _ActivityItem(
      emoji: "⏱",
      bgColor: Color(0xffF0FBF7),
      title: "Punched In",
      subtitle: "09:02 AM",
    ),
    _ActivityItem(
      emoji: "☕",
      bgColor: Color(0xffFFF3ED),
      title: "Tea Break",
      subtitle: "11:15 AM · 12 min",
    ),
    _ActivityItem(
      emoji: "🍱",
      bgColor: Color(0xffEAF3FA),
      title: "Lunch Break",
      subtitle: "01:00 PM · 40 min",
    ),
    _ActivityItem(
      emoji: "🟢",
      bgColor: Color(0xffF3EEFC),
      title: "Currently working",
      subtitle: "Since 02:10 PM",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileCard(),
      mobileLandscape: _mobileCard(),

      tabletPortrait: _tabletCard(),
      tabletLandscape: _tabletCard(),

      websiteMobile: _mobileCard(),
      websiteDesktop: _desktopCard(),
    );
  }

  /// ===========================================================
  /// MOBILE — activity tiles stacked vertically, full width, all 4 shown
  /// ===========================================================
  Widget _mobileCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(right: 6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffE76F51),
                ),
              ),
              const Text(
                "Recent Activity",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Stacked vertical list — one tile per row, full width
          Column(
            children: List.generate(_activities.length * 2 - 1, (index) {
              if (index.isOdd) {
                return const SizedBox(height: 8);
              }
              final activity = _activities[index ~/ 2];
              return _activityTile(
                activity,
                iconBoxSize: 30,
                emojiFontSize: 14,
                titleFontSize: 11,
                subtitleFontSize: 9,
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// TABLET — horizontal row, only first 3 tiles shown (fits width)
  /// ===========================================================
  Widget _tabletCard() {
    final visibleActivities = _activities.take(3).toList();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(right: 7),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffE76F51),
                ),
              ),
              const Text(
                "Recent Activity",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: List.generate(visibleActivities.length * 2 - 1, (index) {
              if (index.isOdd) {
                return const SizedBox(width: 14);
              }
              final activity = visibleActivities[index ~/ 2];
              return Expanded(
                child: _activityTile(
                  activity,
                  iconBoxSize: 30,
                  emojiFontSize: 14,
                  titleFontSize: 11,
                  subtitleFontSize: 9,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP — original design, unchanged, all 4 tiles horizontal
  /// ===========================================================
  Widget _desktopCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 8),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffE76F51),
                ),
              ),
              const Text(
                "Recent Activity",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: List.generate(_activities.length * 2 - 1, (index) {
              if (index.isOdd) {
                return const SizedBox(width: 16);
              }
              final activity = _activities[index ~/ 2];
              return Expanded(
                child: _activityTile(
                  activity,
                  iconBoxSize: 32,
                  emojiFontSize: 15,
                  titleFontSize: 12,
                  subtitleFontSize: 10,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED ACTIVITY TILE — reused by all 3 layouts with different sizing
  /// ===========================================================
  Widget _activityTile(
      _ActivityItem item, {
        required double iconBoxSize,
        required double emojiFontSize,
        required double titleFontSize,
        required double subtitleFontSize,
      }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xffF7F8FC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: iconBoxSize,
            height: iconBoxSize,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              item.emoji,
              style: TextStyle(fontSize: emojiFontSize),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff2B2D42),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: subtitleFontSize,
                    color: Colors.grey.shade500,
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

class _ActivityItem {
  final String emoji;
  final Color bgColor;
  final String title;
  final String subtitle;

  const _ActivityItem({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}