import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:flutter/material.dart';

class TeamStatusCard extends StatelessWidget {
  const TeamStatusCard({super.key});

  static const List<_TeamMember> _members = [
    _TeamMember(name: "Riya Sharma", initial: "R", color: Color(0xffE8A23A), isOnline: true),
    _TeamMember(name: "Arjun Mehta", initial: "A", color: Color(0xff5B6FE0), isOnline: true),
    _TeamMember(name: "Priya Nair", initial: "P", color: Color(0xffE76F51), isOnline: false),
    _TeamMember(name: "Karan Verma", initial: "K", color: Color(0xff2A9D8F), isOnline: true),
    _TeamMember(name: "Sneha Iyer", initial: "S", color: Color(0xff9B5DE5), isOnline: false),
    _TeamMember(name: "Rahul Desai", initial: "R", color: Color(0xff2A6F97), isOnline: true),
    _TeamMember(name: "Ananya Rao", initial: "A", color: Color(0xffE8A23A), isOnline: true),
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
  /// MOBILE — fixed compact height, vertical scrollable member list
  /// ===========================================================
  Widget _mobileCard() {
    final onlineCount = _members.where((m) => m.isOnline).length;

    return Container(
      width: double.infinity,
      height: 190,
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
                  color: Color(0xff2A9D8F),
                ),
              ),
              const Text(
                "Team Status",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
              const Spacer(),
              Text(
                "$onlineCount online",
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// Scrollable member list
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: _members.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return _memberTile(
                  _members[index],
                  avatarSize: 26,
                  initialFontSize: 11,
                  nameFontSize: 11,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// TABLET — members laid out horizontally in a single row
  /// (matches the tablet mockup, no scroll needed)
  /// ===========================================================
  Widget _tabletCard() {
    final onlineCount = _members.where((m) => m.isOnline).length;

    // Show the first 3 members side by side — matches the tablet mockup's
    // horizontal layout, which doesn't have room for a full scrollable list.
    final visibleMembers = _members.take(3).toList();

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
                  color: Color(0xff2A9D8F),
                ),
              ),
              const Text(
                "Team Status",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
              const Spacer(),
              Text(
                "$onlineCount online",
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// Horizontal row of members
          Row(
            children: List.generate(visibleMembers.length * 2 - 1, (index) {
              if (index.isOdd) {
                return const SizedBox(width: 16);
              }
              final member = visibleMembers[index ~/ 2];
              return Expanded(
                child: _memberTile(
                  member,
                  avatarSize: 26,
                  initialFontSize: 11,
                  nameFontSize: 11,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// DESKTOP — original design, unchanged, full scrollable list
  /// stretched to match sibling cards via IntrinsicHeight
  /// ===========================================================
  Widget _desktopCard() {
    final onlineCount = _members.where((m) => m.isOnline).length;

    return Container(
      width: double.infinity,
      height: double.infinity,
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
                  color: Color(0xff2A9D8F),
                ),
              ),
              const Text(
                "Team Status",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2B2D42),
                ),
              ),
              const Spacer(),
              Text(
                "$onlineCount online",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: _members.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                return _memberTile(
                  _members[index],
                  avatarSize: 32,
                  initialFontSize: 13,
                  nameFontSize: 13,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED MEMBER TILE — reused by all 3 layouts with different sizing
  /// ===========================================================
  Widget _memberTile(
      _TeamMember member, {
        required double avatarSize,
        required double initialFontSize,
        required double nameFontSize,
      }) {
    return Row(
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: member.color,
          ),
          alignment: Alignment.center,
          child: Text(
            member.initial,
            style: TextStyle(
              color: Colors.white,
              fontSize: initialFontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            member.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: nameFontSize,
              color: const Color(0xff2B2D42),
            ),
          ),
        ),
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: member.isOnline
                ? const Color(0xff2A9D8F)
                : const Color(0xffD9455F),
          ),
        ),
      ],
    );
  }
}

class _TeamMember {
  final String name;
  final String initial;
  final Color color;
  final bool isOnline;

  const _TeamMember({
    required this.name,
    required this.initial,
    required this.color,
    required this.isOnline,
  });
}