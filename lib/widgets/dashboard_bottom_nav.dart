import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum DashboardTab { home, sales, inventory, reports, settings }

class DashboardBottomNav extends StatelessWidget {
  const DashboardBottomNav({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final DashboardTab selectedTab;
  final ValueChanged<DashboardTab> onTabSelected;

  static const List<_TabItem> _tabs = [
    _TabItem(tab: DashboardTab.home, label: 'Home', icon: Icons.home_filled),
    _TabItem(tab: DashboardTab.sales, label: 'Sales', icon: Icons.receipt_long),
    _TabItem(
      tab: DashboardTab.inventory,
      label: 'Inventory',
      icon: Icons.inventory_2,
    ),
    _TabItem(
      tab: DashboardTab.reports,
      label: 'Reports',
      icon: Icons.analytics,
    ),
    _TabItem(
      tab: DashboardTab.settings,
      label: 'Settings',
      icon: Icons.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      left: false,
      right: false,
      maintainBottomViewPadding: true,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.82),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0B1C30).withValues(alpha: 0.06),
                  blurRadius: 32,
                  offset: const Offset(0, -12),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _tabs.map((tab) {
                final bool isActive = selectedTab == tab.tab;
                return GestureDetector(
                  onTap: () => onTabSelected(tab.tab),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFFD3E4FE)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tab.icon,
                          size: 24,
                          color: isActive
                              ? const Color(0xFF004ED0)
                              : const Color(0xFF0B1C30).withValues(alpha: 0.5),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tab.label,
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isActive
                                ? const Color(0xFF004ED0)
                                : const Color(
                                    0xFF0B1C30,
                                  ).withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  const _TabItem({required this.tab, required this.label, required this.icon});

  final DashboardTab tab;
  final String label;
  final IconData icon;
}
