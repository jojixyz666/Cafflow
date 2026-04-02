import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/sales_data.dart';
import '../widgets/dashboard_bottom_nav.dart';
import 'dashboard_page.dart';
import 'inventory_page.dart';
import 'reports_page.dart';
import 'settings_page.dart';

class SalesPage extends StatefulWidget {
  const SalesPage({super.key});

  @override
  State<SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<SalesPage> {
  final SalesData _data = SalesData.sample();
  final TextEditingController _searchController = TextEditingController();

  String _selectedCategoryId = 'all';
  String _query = '';
  DashboardTab _selectedTab = DashboardTab.sales;
  late final Map<String, ProductItem> _productById;
  late List<CartLine> _cart;

  @override
  void initState() {
    super.initState();
    _productById = {for (final product in _data.products) product.id: product};
    _cart = List<CartLine>.from(_data.initialCart);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProductItem> get _filteredProducts {
    final String normalized = _query.trim().toLowerCase();
    return _data.products.where((product) {
      final bool categoryMatches =
          _selectedCategoryId == 'all' ||
          product.categoryId == _selectedCategoryId;
      final bool queryMatches =
          normalized.isEmpty || product.name.toLowerCase().contains(normalized);
      return categoryMatches && queryMatches;
    }).toList();
  }

  int get _cartItemCount {
    int count = 0;
    for (final line in _cart) {
      count += line.quantity;
    }
    return count;
  }

  int get _subtotal {
    int total = 0;
    for (final line in _cart) {
      final ProductItem? product = _productById[line.productId];
      if (product != null) {
        total += product.price * line.quantity;
      }
    }
    return total;
  }

  int get _tax => (_subtotal * 0.11).round();

  int get _total => _subtotal + _tax;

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

  void _changeQuantity(String productId, int delta) {
    setState(() {
      final int index = _cart.indexWhere((line) => line.productId == productId);
      if (index == -1) {
        if (delta > 0) {
          _cart = [..._cart, CartLine(productId: productId, quantity: delta)];
        }
        return;
      }

      final CartLine line = _cart[index];
      final int nextQuantity = line.quantity + delta;
      if (nextQuantity <= 0) {
        _cart = [..._cart.where((entry) => entry.productId != productId)];
      } else {
        _cart[index] = line.copyWith(quantity: nextQuantity);
      }
    });
  }

  void _addProductToCart(ProductItem product) {
    if (product.stockState == ProductStockState.outOfStock) {
      return;
    }
    _changeQuantity(product.id, 1);
  }

  void _handleTabSelect(DashboardTab tab) {
    if (tab == DashboardTab.home) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
      );
      return;
    }

    if (tab == DashboardTab.inventory) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const InventoryPage()),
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

  Widget _networkImage(String imageUrl) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: _SalesColors.surfaceContainerHighest,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: _SalesColors.outline,
          ),
        );
      },
    );
  }

  Color _badgeBackground(ProductStockState state) {
    switch (state) {
      case ProductStockState.inStock:
        return _SalesColors.secondaryContainer.withValues(alpha: 0.3);
      case ProductStockState.lowStock:
        return _SalesColors.errorContainer;
      case ProductStockState.outOfStock:
        return _SalesColors.error;
    }
  }

  Color _badgeForeground(ProductStockState state) {
    switch (state) {
      case ProductStockState.inStock:
        return _SalesColors.onSecondaryContainer;
      case ProductStockState.lowStock:
        return _SalesColors.onErrorContainer;
      case ProductStockState.outOfStock:
        return _SalesColors.onError;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double panelHeight = (MediaQuery.sizeOf(context).height * 0.44).clamp(
      310.0,
      420.0,
    );

    return Scaffold(
      backgroundColor: _SalesColors.surface,
      bottomNavigationBar: DashboardBottomNav(
        selectedTab: _selectedTab,
        onTabSelected: _handleTabSelect,
      ),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                Container(
                  height: 64,
                  color: _SalesColors.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.menu,
                          color: _SalesColors.primary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'New Transaction',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: _SalesColors.primary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.search,
                          color: _SalesColors.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, panelHeight + 24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: _SalesColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.search,
                                    color: _SalesColors.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 10),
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
                                        color: _SalesColors.onSurface,
                                      ),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText:
                                            'Search products or scan barcode...',
                                        hintStyle: GoogleFonts.manrope(
                                          color: _SalesColors.onSurfaceVariant
                                              .withValues(alpha: 0.6),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.qr_code_scanner,
                                    color: _SalesColors.primary,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 42,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final ProductCategory category =
                                      _data.categories[index];
                                  final bool isSelected =
                                      _selectedCategoryId == category.id;
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedCategoryId = category.id;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 180,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? _SalesColors.primary
                                            : _SalesColors.surfaceContainerLow,
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        category.label,
                                        style: GoogleFonts.manrope(
                                          fontWeight: isSelected
                                              ? FontWeight.w800
                                              : FontWeight.w600,
                                          fontSize: 13,
                                          color: isSelected
                                              ? _SalesColors.onPrimary
                                              : _SalesColors.onSurfaceVariant,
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
                            const SizedBox(height: 16),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _filteredProducts.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    childAspectRatio: 0.65,
                                  ),
                              itemBuilder: (context, index) {
                                final ProductItem product =
                                    _filteredProducts[index];
                                final bool outOfStock =
                                    product.stockState ==
                                    ProductStockState.outOfStock;

                                return GestureDetector(
                                  onTap: () => _addProductToCart(product),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _SalesColors.surfaceContainerLow,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Expanded(
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            child: Stack(
                                              fit: StackFit.expand,
                                              children: [
                                                _networkImage(product.imageUrl),
                                                if (outOfStock)
                                                  Container(
                                                    color: Colors.white
                                                        .withValues(alpha: 0.4),
                                                    alignment: Alignment.center,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 12,
                                                            vertical: 6,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color:
                                                            _SalesColors.error,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              999,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        'OUT OF STOCK',
                                                        style:
                                                            GoogleFonts.manrope(
                                                              color:
                                                                  _SalesColors
                                                                      .onError,
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w800,
                                                              letterSpacing:
                                                                  0.8,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          product.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: outOfStock
                                                ? _SalesColors.onSurface
                                                      .withValues(alpha: 0.5)
                                                : _SalesColors.onSurface,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                _formatRupiah(product.price),
                                                style:
                                                    GoogleFonts.plusJakartaSans(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: outOfStock
                                                          ? _SalesColors
                                                                .onSurface
                                                                .withValues(
                                                                  alpha: 0.4,
                                                                )
                                                          : _SalesColors
                                                                .primary,
                                                    ),
                                              ),
                                            ),
                                            if (!outOfStock)
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: _badgeBackground(
                                                    product.stockState,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                ),
                                                child: Text(
                                                  product.stockLabel,
                                                  style: GoogleFonts.manrope(
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w800,
                                                    letterSpacing: 0.7,
                                                    color: _badgeForeground(
                                                      product.stockState,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 8,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 980),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: panelHeight,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.86),
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color: _SalesColors.primary.withValues(alpha: 0.1),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _SalesColors.onSurface.withValues(
                              alpha: 0.06,
                            ),
                            blurRadius: 32,
                            offset: const Offset(0, -12),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Current Cart',
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        const Spacer(),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _SalesColors.primary
                                                .withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: Text(
                                            '$_cartItemCount Items',
                                            style: GoogleFonts.manrope(
                                              fontSize: 12,
                                              color: _SalesColors.primary,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    if (_cart.isEmpty)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 20,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Cart is empty. Tap a product to add.',
                                            style: GoogleFonts.manrope(
                                              color:
                                                  _SalesColors.onSurfaceVariant,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      )
                                    else
                                      ..._cart.map((line) {
                                        final ProductItem? product =
                                            _productById[line.productId];
                                        if (product == null) {
                                          return const SizedBox.shrink();
                                        }
                                        final int lineTotal =
                                            line.quantity * product.price;
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 10,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: _SalesColors
                                                  .surfaceContainerLow
                                                  .withValues(alpha: 0.5),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: SizedBox(
                                                    width: 58,
                                                    height: 58,
                                                    child: _networkImage(
                                                      product.imageUrl,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        product.name,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            GoogleFonts.plusJakartaSans(
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: _SalesColors
                                                                  .onSurface,
                                                            ),
                                                      ),
                                                      const SizedBox(height: 2),
                                                      Text(
                                                        _formatRupiah(
                                                          lineTotal,
                                                        ),
                                                        style:
                                                            GoogleFonts.manrope(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w800,
                                                              color:
                                                                  _SalesColors
                                                                      .primary,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 6,
                                                        vertical: 4,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: _SalesColors
                                                        .surfaceContainerLowest,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          999,
                                                        ),
                                                    border: Border.all(
                                                      color: _SalesColors
                                                          .outlineVariant
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      _QtyButton(
                                                        icon: Icons.remove,
                                                        onPressed: () {
                                                          _changeQuantity(
                                                            line.productId,
                                                            -1,
                                                          );
                                                        },
                                                      ),
                                                      SizedBox(
                                                        width: 18,
                                                        child: Text(
                                                          '${line.quantity}',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              GoogleFonts.manrope(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                        ),
                                                      ),
                                                      _QtyButton(
                                                        icon: Icons.add,
                                                        onPressed: () {
                                                          _changeQuantity(
                                                            line.productId,
                                                            1,
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    const SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                            color: _SalesColors.outlineVariant
                                                .withValues(alpha: 0.15),
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Column(
                                        children: [
                                          _SummaryRow(
                                            label: 'Subtotal',
                                            value: _formatRupiah(_subtotal),
                                          ),
                                          const SizedBox(height: 6),
                                          _SummaryRow(
                                            label: 'Tax (11%)',
                                            value: _formatRupiah(_tax),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                              child: SizedBox(
                                height: 62,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      colors: [
                                        _SalesColors.primary,
                                        _SalesColors.primaryContainer,
                                      ],
                                    ),
                                  ),
                                  child: TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      foregroundColor: _SalesColors.onPrimary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Payment',
                                              style: GoogleFonts.manrope(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 1.0,
                                                color: Colors.white.withValues(
                                                  alpha: 0.8,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              _formatRupiah(_total),
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Text(
                                          'Checkout',
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: Colors.white,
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

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 17, color: _SalesColors.primary),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            color: _SalesColors.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.manrope(
            color: _SalesColors.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SalesColors {
  static const Color primary = Color(0xFF004ED0);
  static const Color primaryContainer = Color(0xFF2C68F0);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF424656);

  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerHighest = Color(0xFFD3E4FE);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  static const Color secondaryContainer = Color(0xFF6CF8BB);
  static const Color onSecondaryContainer = Color(0xFF00714D);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color outline = Color(0xFF727687);
  static const Color outlineVariant = Color(0xFFC2C6D8);
}
