import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/dashboard_bottom_nav.dart';
import 'dashboard_page.dart';
import 'inventory_page.dart';
import 'reports_page.dart';
import 'sales_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  DashboardTab _selectedTab = DashboardTab.settings;
  bool _darkModeEnabled = false;

  void _handleTabSelect(DashboardTab tab) {
    if (tab == DashboardTab.home) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
      );
      return;
    }

    if (tab == DashboardTab.sales) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const SalesPage()),
      );
      return;
    }

    if (tab == DashboardTab.inventory) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const InventoryPage()),
      );
      return;
    }

    if (tab == DashboardTab.reports) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const ReportsPage()),
      );
      return;
    }

    setState(() {
      _selectedTab = tab;
    });
  }

  Widget _avatar(String url) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: _SettingsColors.surfaceContainer,
          alignment: Alignment.center,
          child: const Icon(
            Icons.person,
            color: _SettingsColors.onSurfaceVariant,
          ),
        );
      },
    );
  }

  Widget _groupTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 11,
          letterSpacing: 1.0,
          fontWeight: FontWeight.w700,
          color: _SettingsColors.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    Color? tint,
    VoidCallback? onTap,
    bool dense = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 14,
          vertical: dense ? 12 : 14,
        ),
        child: Row(
          children: [
            Icon(icon, color: tint ?? _SettingsColors.onSurfaceVariant),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: tint ?? _SettingsColors.onSurface,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _SettingsColors.primary,
                      ),
                    ),
                ],
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right,
                  color: _SettingsColors.onSurfaceVariant,
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _SettingsColors.surface,
      bottomNavigationBar: DashboardBottomNav(
        selectedTab: _selectedTab,
        onTabSelected: _handleTabSelect,
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 64,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => const DashboardPage(),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: _SettingsColors.primary,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Settings',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontWeight: FontWeight.w700,
                              fontSize: 19,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _SettingsColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: _SettingsColors.onSurface.withValues(
                            alpha: 0.04,
                          ),
                          blurRadius: 30,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SizedBox(
                                width: 82,
                                height: 82,
                                child: _avatar(
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBpUzRCqjiRY-jjNO9_wVw10te7O4AMviD-yze9u0kGFWKLc1Kj-U5Nw47EesJQaOiyybEFFlbpTyxAzxgQqLXEIrbOr7HPjynqzlBlQVqghm_gqkFv4v6NTgW4C9wkWzt71WsHGVr6JyGJIY5WUIdYzPtPRFUpHJ_s45f1XQ_YMycMibW1EGdatWpSG_7cuGTsHbIHSWA4GkOGDBHA6n6TfrFBr3k0Mxg_GXgGR3xcy4y8jNalOm8Gx-xwfKp0ZnacUfECYJBaIfWz',
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -6,
                              right: -6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: _SettingsColors.secondary,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color:
                                        _SettingsColors.surfaceContainerLowest,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.verified,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Adi Santoso',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const Icon(
                                  Icons.admin_panel_settings,
                                  size: 16,
                                  color: _SettingsColors.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Admin',
                                  style: GoogleFonts.manrope(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: _SettingsColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 138,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: _SettingsColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _SettingsColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.store,
                                  color: _SettingsColors.primary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Warung Kopi Senja',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Main Branch',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  color: _SettingsColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 138,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: _SettingsColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _SettingsColors.secondary.withValues(
                                    alpha: 0.1,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.cloud_done,
                                  color: _SettingsColors.secondary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Backup & Sync',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Sync 2m ago',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  color: _SettingsColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _groupTitle('STORE MANAGEMENT'),
                  Container(
                    decoration: BoxDecoration(
                      color: _SettingsColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _tile(icon: Icons.group, title: 'User Management'),
                        _tile(
                          icon: Icons.receipt,
                          title: 'Receipt Customization',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _groupTitle('APP PREFERENCES'),
                  Container(
                    decoration: BoxDecoration(
                      color: _SettingsColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _tile(
                          icon: Icons.dark_mode,
                          title: 'Dark Mode',
                          trailing: Switch.adaptive(
                            value: _darkModeEnabled,
                            onChanged: (value) {
                              setState(() {
                                _darkModeEnabled = value;
                              });
                            },
                            activeThumbColor: _SettingsColors.primary,
                          ),
                        ),
                        _tile(
                          icon: Icons.language,
                          title: 'Language',
                          subtitle: 'English (US)',
                        ),
                        _tile(
                          icon: Icons.notifications_active,
                          title: 'Notifications',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _groupTitle('SUPPORT'),
                  Container(
                    decoration: BoxDecoration(
                      color: _SettingsColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _tile(
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          trailing: const Icon(
                            Icons.open_in_new,
                            color: _SettingsColors.onSurfaceVariant,
                            size: 18,
                          ),
                        ),
                        _tile(
                          icon: Icons.logout,
                          title: 'Log Out',
                          tint: _SettingsColors.error,
                          trailing: const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Version 2.4.1 (Fluid Merchant)',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.manrope(
                      fontSize: 10,
                      letterSpacing: 1.2,
                      color: _SettingsColors.onSurfaceVariant.withValues(
                        alpha: 0.4,
                      ),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsColors {
  static const Color primary = Color(0xFF004ED0);
  static const Color secondary = Color(0xFF006C49);

  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF424656);

  static const Color surfaceContainer = Color(0xFFE5EEFF);
  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  static const Color error = Color(0xFFBA1A1A);
}
