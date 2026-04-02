import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/inventory_data.dart';
import '../widgets/dashboard_bottom_nav.dart';
import 'dashboard_page.dart';
import 'reports_page.dart';
import 'sales_page.dart';
import 'settings_page.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  final InventoryData _data = InventoryData.sample();
  final TextEditingController _searchController = TextEditingController();

  DashboardTab _selectedTab = DashboardTab.inventory;
  String _selectedCategoryId = 'all';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<InventoryItem> get _filteredItems {
    final String normalized = _query.trim().toLowerCase();
    return _data.items.where((item) {
      final bool categoryMatches =
          _selectedCategoryId == 'all' ||
          item.categoryId == _selectedCategoryId;
      final bool queryMatches =
          normalized.isEmpty || item.name.toLowerCase().contains(normalized);
      return categoryMatches && queryMatches;
    }).toList();
  }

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

    if (tab == DashboardTab.settings) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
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

  String _formatRupiah(int value) {
    final String source = value.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < source.length; i++) {
      final int indexFromEnd = source.length - i;
      buffer.write(source[i]);
      if (indexFromEnd > 1 && indexFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp ${buffer.toString()}';
  }

  Widget _imageThumb(String imageUrl) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: _InventoryColors.surfaceContainer,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: _InventoryColors.outline,
          ),
        );
      },
    );
  }

  Color _stockBg(InventoryStockState state) {
    switch (state) {
      case InventoryStockState.inStock:
        return _InventoryColors.secondaryContainer;
      case InventoryStockState.lowStock:
        return _InventoryColors.errorContainer;
      case InventoryStockState.outOfStock:
        return _InventoryColors.onSurfaceVariant.withValues(alpha: 0.1);
    }
  }

  Color _stockFg(InventoryStockState state) {
    switch (state) {
      case InventoryStockState.inStock:
        return _InventoryColors.onSecondaryContainer;
      case InventoryStockState.lowStock:
        return _InventoryColors.onErrorContainer;
      case InventoryStockState.outOfStock:
        return _InventoryColors.onSurfaceVariant;
    }
  }

  Color _metaColor(InventoryStockState state) {
    switch (state) {
      case InventoryStockState.inStock:
        return _InventoryColors.onSurfaceVariant.withValues(alpha: 0.7);
      case InventoryStockState.lowStock:
        return _InventoryColors.error;
      case InventoryStockState.outOfStock:
        return _InventoryColors.onSurfaceVariant.withValues(alpha: 0.6);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _InventoryColors.surface,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 74),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: _InventoryColors.primary,
          foregroundColor: _InventoryColors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.add),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        selectedTab: _selectedTab,
        onTabSelected: _handleTabSelect,
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              height: 64,
              color: _InventoryColors.surface,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.menu, color: _InventoryColors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Inventory',
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w700,
                        fontSize: 19,
                        color: _InventoryColors.primary,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.search,
                    color: _InventoryColors.onSurface.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 32,
                      height: 32,
                      child: _imageThumb(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuA3gxGrr7qkZU_m5Mhrg1dxZtoZCBn18XYbMchkpTpYuxvOcJMXLMBgyYpK04x2W4r6XoEAKpEu_aHCQCm4SrcQIxyewANcT2oFWsuUJp54empjX5NTMo6WlrDKeEBT79ujhx9GxqLRsRXeG0EPT4bXCGz4ATQkLxRWlcRZDslqvturC54iFHT7hwgxtuL8vmZAN9Q0Ej1om8gN44OsZuu0y0QnWljJeG1gT4fnFdfXC0UnAumLiJxHf8Mh-4yzeRSiQnWtp0i36GcR',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 860),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: _InventoryColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search,
                                color: _InventoryColors.onSurfaceVariant
                                    .withValues(alpha: 0.5),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (value) {
                                    setState(() {
                                      _query = value;
                                    });
                                  },
                                  style: GoogleFonts.manrope(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: 'Search products, SKUs...',
                                    hintStyle: GoogleFonts.manrope(
                                      color: _InventoryColors.onSurfaceVariant
                                          .withValues(alpha: 0.4),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          height: 44,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final InventoryCategory category =
                                  _data.categories[index];
                              final bool active =
                                  _selectedCategoryId == category.id;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedCategoryId = category.id;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? _InventoryColors.primary
                                        : _InventoryColors.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    category.label,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: active
                                          ? _InventoryColors.onPrimary
                                          : _InventoryColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 8),
                            itemCount: _data.categories.length,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Text(
                              'Product List',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${_filteredItems.length} Items',
                              style: GoogleFonts.manrope(
                                fontSize: 11,
                                letterSpacing: 1.0,
                                color: _InventoryColors.onSurfaceVariant
                                    .withValues(alpha: 0.6),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ..._filteredItems.map((item) {
                          final bool disabled =
                              item.stockState == InventoryStockState.outOfStock;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 180),
                              opacity: disabled ? 0.72 : 1,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color:
                                      _InventoryColors.surfaceContainerLowest,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: SizedBox(
                                        width: 82,
                                        height: 82,
                                        child: ColorFiltered(
                                          colorFilter: disabled
                                              ? const ColorFilter.matrix([
                                                  0.2126,
                                                  0.7152,
                                                  0.0722,
                                                  0,
                                                  0,
                                                  0.2126,
                                                  0.7152,
                                                  0.0722,
                                                  0,
                                                  0,
                                                  0.2126,
                                                  0.7152,
                                                  0.0722,
                                                  0,
                                                  0,
                                                  0,
                                                  0,
                                                  0,
                                                  1,
                                                  0,
                                                ])
                                              : const ColorFilter.mode(
                                                  Colors.transparent,
                                                  BlendMode.dst,
                                                ),
                                          child: _imageThumb(item.imageUrl),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  item.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style:
                                                      GoogleFonts.plusJakartaSans(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: _InventoryColors
                                                            .onSurface,
                                                      ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.more_vert,
                                                color: _InventoryColors
                                                    .onSurfaceVariant
                                                    .withValues(alpha: 0.4),
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            _formatRupiah(item.price),
                                            style: GoogleFonts.manrope(
                                              color: _InventoryColors.primary,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Wrap(
                                            spacing: 6,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.center,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: _stockBg(
                                                    item.stockState,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                ),
                                                child: Text(
                                                  item.stockText,
                                                  style: GoogleFonts.manrope(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w800,
                                                    letterSpacing: 0.7,
                                                    color: _stockFg(
                                                      item.stockState,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                item.metaText,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: _metaColor(
                                                    item.stockState,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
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
}

class _InventoryColors {
  static const Color primary = Color(0xFF004ED0);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF424656);

  static const Color surfaceContainer = Color(0xFFE5EEFF);
  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  static const Color secondaryContainer = Color(0xFF6CF8BB);
  static const Color onSecondaryContainer = Color(0xFF00714D);

  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color outline = Color(0xFF727687);
}
