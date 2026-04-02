import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/app_top_bar.dart';
import '../widgets/dashboard_bottom_nav.dart';
import '../widgets/tab_navigation.dart';
import 'dashboard_page.dart';
import 'inventory_page.dart';
import 'sales_page.dart';
import 'settings_page.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DashboardTab _selectedTab = DashboardTab.reports;
  String _selectedPeriod = 'Today';

  static const List<String> _periods = ['Today', 'This Week', 'This Month'];

  void _handleTabSelect(DashboardTab tab) {
    if (tab == DashboardTab.home) {
      pushReplacementNoAnimation(context, const DashboardPage());
      return;
    }

    if (tab == DashboardTab.sales) {
      pushReplacementNoAnimation(context, const SalesPage());
      return;
    }

    if (tab == DashboardTab.inventory) {
      pushReplacementNoAnimation(context, const InventoryPage());
      return;
    }

    if (tab == DashboardTab.settings) {
      pushReplacementNoAnimation(context, const SettingsPage());
      return;
    }

    setState(() {
      _selectedTab = tab;
    });
  }

  Widget _kpiCard({
    required String title,
    required String value,
    required String delta,
    required IconData icon,
    required Color tone,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _ReportsColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: tone, size: 20),
              ),
              const Spacer(),
              Text(
                delta,
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: _ReportsColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.manrope(
              fontSize: 12,
              color: _ReportsColors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _ReportsColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(String label, double fraction, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: _ReportsColors.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 10,
              backgroundColor: _ReportsColors.surfaceContainerLow,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _ReportsColors.surface,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: DashboardBottomNav(
        selectedTab: _selectedTab,
        onTabSelected: _handleTabSelect,
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(
              title: 'Reports',
              backgroundColor: _ReportsColors.surface,
              horizontalPadding: 20,
              titleStyle: GoogleFonts.plusJakartaSans(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: _ReportsColors.onSurface,
              ),
              leading: const Icon(
                Icons.analytics,
                color: _ReportsColors.primary,
                size: 24,
              ),
              trailing: [
                Icon(
                  Icons.calendar_today,
                  size: 20,
                  color: _ReportsColors.onSurfaceVariant,
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 860),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final String period = _periods[index];
                              final bool active = period == _selectedPeriod;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedPeriod = period;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? _ReportsColors.primary
                                        : _ReportsColors.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    period,
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? _ReportsColors.onPrimary
                                          : _ReportsColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 8),
                            itemCount: _periods.length,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                _ReportsColors.primary,
                                _ReportsColors.primaryContainer,
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'NET REVENUE',
                                      style: GoogleFonts.manrope(
                                        fontSize: 11,
                                        letterSpacing: 1.0,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white.withValues(
                                          alpha: 0.8,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Rp 9.870.000',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '+14.2% vs previous period',
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white.withValues(
                                          alpha: 0.92,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.trending_up,
                                color: Colors.white,
                                size: 34,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.1,
                          children: [
                            _kpiCard(
                              title: 'Orders',
                              value: '137',
                              delta: '+8.9%',
                              icon: Icons.receipt_long,
                              tone: _ReportsColors.primary,
                            ),
                            _kpiCard(
                              title: 'Avg Ticket',
                              value: 'Rp 72.000',
                              delta: '+4.3%',
                              icon: Icons.point_of_sale,
                              tone: _ReportsColors.secondary,
                            ),
                            _kpiCard(
                              title: 'Refunds',
                              value: 'Rp 120.000',
                              delta: '-1.2%',
                              icon: Icons.reply,
                              tone: _ReportsColors.tertiary,
                            ),
                            _kpiCard(
                              title: 'Customers',
                              value: '89',
                              delta: '+11.4%',
                              icon: Icons.groups,
                              tone: _ReportsColors.primaryContainer,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _ReportsColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Category Performance',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 14),
                              _bar('Coffee', 0.78, _ReportsColors.primary),
                              const SizedBox(height: 12),
                              _bar('Pastry', 0.52, _ReportsColors.secondary),
                              const SizedBox(height: 12),
                              _bar('Non-Coffee', 0.38, _ReportsColors.tertiary),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _ReportsColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Top Products',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _topLine('Iced Caramel Latte', '64 sold'),
                              _topLine('Signature Arabica', '52 sold'),
                              _topLine('Classic Lemon Tea', '31 sold'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topLine(String name, String sold) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _ReportsColors.onSurface,
              ),
            ),
          ),
          Text(
            sold,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _ReportsColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportsColors {
  static const Color primary = Color(0xFF004ED0);
  static const Color primaryContainer = Color(0xFF2C68F0);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color secondary = Color(0xFF006C49);
  static const Color tertiary = Color(0xFF51596F);

  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF424656);

  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
}
