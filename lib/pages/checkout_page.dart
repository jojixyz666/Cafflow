import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/sales_data.dart';
import '../widgets/app_top_bar.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({
    super.key,
    required this.cart,
    required this.productById,
  });

  final List<CartLine> cart;
  final Map<String, ProductItem> productById;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _amountController = TextEditingController();

  static const List<_PaymentMethod> _paymentMethods = <_PaymentMethod>[
    _PaymentMethod(
      id: 'cash',
      label: 'Cash',
      icon: Icons.payments,
      highlighted: true,
    ),
    _PaymentMethod(id: 'qris', label: 'QRIS', icon: Icons.qr_code_2),
    _PaymentMethod(id: 'card', label: 'Card', icon: Icons.credit_card),
    _PaymentMethod(
      id: 'paypal',
      label: 'PayPal',
      icon: Icons.account_balance_wallet,
    ),
    _PaymentMethod(
      id: 'bank_transfer',
      label: 'Bank Transfer',
      icon: Icons.account_balance,
    ),
  ];

  String _selectedPaymentId = 'cash';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  int get _subtotal {
    int total = 0;
    for (final CartLine line in widget.cart) {
      final ProductItem? product = widget.productById[line.productId];
      if (product != null) {
        total += product.price * line.quantity;
      }
    }
    return total;
  }

  int get _receivedAmount {
    final String digitsOnly = _amountController.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.isEmpty) {
      return 0;
    }
    return int.tryParse(digitsOnly) ?? 0;
  }

  int get _tax => (_subtotal * 0.11).round();

  int get _grandTotal => _subtotal + _tax;

  int get _changeAmount {
    if (_receivedAmount <= _grandTotal) {
      return 0;
    }
    return _receivedAmount - _grandTotal;
  }

  bool get _canComplete => _receivedAmount >= _grandTotal && _grandTotal > 0;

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
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: _CheckoutColors.surfaceContainerHigh,
            alignment: Alignment.center,
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: _CheckoutColors.outline,
            ),
          );
        },
      ),
    );
  }

  void _setQuickCash(int value) {
    setState(() {
      _amountController.text = value.toString();
    });
  }

  void _completeTransaction() {
    if (!_canComplete) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Transaksi berhasil diproses',
          style: GoogleFonts.manrope(fontWeight: FontWeight.w700),
        ),
      ),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _CheckoutColors.surface,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
          decoration: BoxDecoration(
            color: _CheckoutColors.surface.withValues(alpha: 0.95),
            border: Border(
              top: BorderSide(
                color: _CheckoutColors.outlineVariant.withValues(alpha: 0.35),
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Balance',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            color: _CheckoutColors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _formatRupiah(_grandTotal),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: _CheckoutColors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Change',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          color: _CheckoutColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _formatRupiah(_changeAmount),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: _CheckoutColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [
                        _CheckoutColors.primary,
                        _CheckoutColors.primaryContainer,
                      ],
                    ),
                  ),
                  child: TextButton.icon(
                    onPressed: _canComplete ? _completeTransaction : null,
                    icon: const Icon(Icons.check_circle, size: 20),
                    label: Text(
                      'COMPLETE TRANSACTION',
                      style: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        letterSpacing: 0.3,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white.withValues(alpha: 0.7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(
              title: 'Checkout',
              backgroundColor: _CheckoutColors.surface,
              horizontalPadding: 20,
              titleStyle: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w700,
                fontSize: 19,
                color: _CheckoutColors.primary,
              ),
              leading: GestureDetector(
                onTap: () => Navigator.of(context).pop(false),
                child: const Icon(
                  Icons.arrow_back,
                  size: 24,
                  color: _CheckoutColors.primary,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 200),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Order Summary',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: _CheckoutColors.onSurface,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _CheckoutColors.secondaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '${widget.cart.length} Items',
                                style: GoogleFonts.manrope(
                                  color: _CheckoutColors.onSecondaryContainer,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ...widget.cart.map((line) {
                          final ProductItem? product = widget.productById[line.productId];
                          if (product == null) {
                            return const SizedBox.shrink();
                          }

                          final int lineTotal = product.price * line.quantity;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _CheckoutColors.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 64,
                                    height: 64,
                                    child: _imageThumb(product.imageUrl),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: _CheckoutColors.onSurface,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${line.quantity}x ${_formatRupiah(product.price)}',
                                          style: GoogleFonts.manrope(
                                            fontSize: 12,
                                            color: _CheckoutColors.onSurfaceVariant,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _formatRupiah(lineTotal),
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: _CheckoutColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: _CheckoutColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              _AmountRow(
                                label: 'Subtotal',
                                value: _formatRupiah(_subtotal),
                                labelColor: _CheckoutColors.onSurfaceVariant,
                                valueColor: _CheckoutColors.onSurface,
                              ),
                              const SizedBox(height: 8),
                              _AmountRow(
                                label: 'PPN (11%)',
                                value: _formatRupiah(_tax),
                                labelColor: _CheckoutColors.onSurfaceVariant,
                                valueColor: _CheckoutColors.primary,
                              ),
                              const SizedBox(height: 10),
                              Container(
                                height: 1,
                                color: _CheckoutColors.outlineVariant
                                    .withValues(alpha: 0.5),
                              ),
                              const SizedBox(height: 10),
                              _AmountRow(
                                label: 'Total',
                                value: _formatRupiah(_grandTotal),
                                labelColor: _CheckoutColors.onSurface,
                                valueColor: _CheckoutColors.primary,
                                emphasize: true,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          'Payment Method',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 1.35,
                              ),
                          itemCount: _paymentMethods.length,
                          itemBuilder: (context, index) {
                            final _PaymentMethod method = _paymentMethods[index];
                            final bool isSelected = method.id == _selectedPaymentId;
                            return TextButton(
                              onPressed: () {
                                setState(() {
                                  _selectedPaymentId = method.id;
                                });
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: isSelected
                                    ? _CheckoutColors.primaryContainer
                                    : _CheckoutColors.surfaceContainerLowest,
                                foregroundColor: isSelected
                                    ? _CheckoutColors.onPrimary
                                    : _CheckoutColors.onSurface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                padding: const EdgeInsets.all(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(method.icon, size: 26),
                                  const SizedBox(height: 4),
                                  Text(
                                    method.label,
                                    style: GoogleFonts.manrope(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: _CheckoutColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Amount Received',
                                    style: GoogleFonts.manrope(
                                      fontWeight: FontWeight.w700,
                                      color: _CheckoutColors.onSurface,
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        _amountController.clear();
                                      });
                                    },
                                    child: Text(
                                      'Clear',
                                      style: GoogleFonts.manrope(
                                        fontWeight: FontWeight.w700,
                                        color: _CheckoutColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: _CheckoutColors.surfaceContainerLowest,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: _CheckoutColors.primary.withValues(alpha: 0.2),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                child: Row(
                                  children: [
                                    Text(
                                      'Rp',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700,
                                        color: _CheckoutColors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextField(
                                        controller: _amountController,
                                        onChanged: (_) {
                                          setState(() {});
                                        },
                                        keyboardType: TextInputType.number,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w800,
                                          color: _CheckoutColors.onSurface,
                                        ),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: '100000',
                                          hintStyle: GoogleFonts.plusJakartaSans(
                                            fontSize: 28,
                                            fontWeight: FontWeight.w800,
                                            color: _CheckoutColors.onSurfaceVariant
                                                .withValues(alpha: 0.4),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _QuickAmountButton(
                                    label: 'Rp 100k',
                                    onTap: () => _setQuickCash(100000),
                                  ),
                                  _QuickAmountButton(
                                    label: 'Rp 150k',
                                    onTap: () => _setQuickCash(150000),
                                  ),
                                  _QuickAmountButton(
                                    label: 'Exact Amount',
                                    onTap: () => _setQuickCash(_grandTotal),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAmountButton extends StatelessWidget {
  const _QuickAmountButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        backgroundColor: _CheckoutColors.surfaceContainerLowest,
        foregroundColor: _CheckoutColors.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      child: Text(
        label,
        style: GoogleFonts.manrope(
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontWeight: emphasize ? FontWeight.w700 : FontWeight.w600,
            fontSize: emphasize ? 18 : 16,
            color: labelColor,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontWeight: emphasize ? FontWeight.w800 : FontWeight.w700,
            fontSize: emphasize ? 24 : 18,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

class _PaymentMethod {
  const _PaymentMethod({
    required this.id,
    required this.label,
    required this.icon,
    this.highlighted = false,
  });

  final String id;
  final String label;
  final IconData icon;
  final bool highlighted;
}

class _CheckoutColors {
  static const Color primary = Color(0xFF004ED0);
  static const Color primaryContainer = Color(0xFF2C68F0);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color secondary = Color(0xFF006C49);
  static const Color secondaryContainer = Color(0xFF6CF8BB);
  static const Color onSecondaryContainer = Color(0xFF00714D);

  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF424656);

  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);

  static const Color outline = Color(0xFF727687);
  static const Color outlineVariant = Color(0xFFC2C6D8);
}
