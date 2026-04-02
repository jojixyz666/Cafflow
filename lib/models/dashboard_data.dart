class DashboardData {
  const DashboardData({
    required this.ownerName,
    required this.storeName,
    required this.profileImageUrl,
    required this.dailyRevenueDisplay,
    required this.revenueGrowthLabel,
    required this.transactionsCount,
    required this.lowStockLabel,
    required this.quickActions,
    required this.topSellers,
  });

  final String ownerName;
  final String storeName;
  final String profileImageUrl;
  final String dailyRevenueDisplay;
  final String revenueGrowthLabel;
  final int transactionsCount;
  final String lowStockLabel;
  final List<QuickActionData> quickActions;
  final List<TopSellerData> topSellers;

  factory DashboardData.sample() {
    return const DashboardData(
      ownerName: 'Rian',
      storeName: 'Warung Kopi Senja',
      profileImageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAvOmkOkN8KmQBJgleNDbYWqygzYluyxO20C3Zg2ljsasJ0XCaiZvPzrPgOsaK9rBg2poLC1vrBic7c7git6QLQLSSb_OcnqGHVWZzX-xSK44iu2Ufts6AfYIvWdRt7f9nwDvngYJM0OpKCKkNGso13JGd0cT_H5Sbr5je86_9RyBGKrGBLRWKTtHuRoTUnPpIyXUrUdMyOwC_ijOokOzCbmHR6XiM0dQfYzouhAQLf-AOiRySxV_QKiWSxyyInLOHWRLknhc3RjB6E',
      dailyRevenueDisplay: '1,248.50',
      revenueGrowthLabel: '+12.4% from yesterday',
      transactionsCount: 42,
      lowStockLabel: '3 Items',
      quickActions: [
        QuickActionData(
          label: 'New Sale',
          iconKey: 'new_sale',
          toneKey: 'primary',
        ),
        QuickActionData(
          label: 'Add Product',
          iconKey: 'add_product',
          toneKey: 'secondary',
        ),
        QuickActionData(
          label: 'Reports',
          iconKey: 'reports',
          toneKey: 'tertiary',
        ),
      ],
      topSellers: [
        TopSellerData(
          name: 'Signature Arabica',
          category: 'Hot Beverages',
          soldCount: 158,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuB81t_S5ZRADQSutV3rW1upTxig2Tow3lP3_axggYvj1BY_qVhLd1zOvAOmMApxOHrpp7c_4gc0aj_ak53Kuo2I0xbQBplfxI5IqElwrlpW8N5DiEC1EviB42_hvwyFN2V50CLkOiyV1GNz7K4EX4EIJPul5TxMd5Pjod_fJsXcvK-vwZsqfjCcc4naWd7bJFeAqVvVqqvNMyrrkTFK9Ul6QwWBG-3UoKU371ftGxgYYCPAeeMJDUr8TMAvUF4ZmATzkwpJ-mN36JYs',
        ),
        TopSellerData(
          name: 'Iced Palm Latte',
          category: 'Cold Beverages',
          soldCount: 124,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuApfWjXfhrBl9VZxqlkFTg9SVm99Q_M9_eOt--HOBwayejcUyppnw1ujjndfyhiz36iSPsLWcDcGzujiVc-l5bGHNUPWPqqnQzcorMHWc-a4Om0eYIwD545edZi0u_DAMiqxdq1zghKWEehE7LBbtvFhJhPnSaRf2zjQUIw3IusZXSyng5EQ6zOJzzW7mlYYzNmX_DY3-1xjhD1INnsSR-eAkSFDfRGR46BRKGA9NlffD2vITuWPp0vKbNzJQ_ojQldIHFUU3lYrASF',
        ),
        TopSellerData(
          name: 'Classic Butter Toast',
          category: 'Bakery',
          soldCount: 86,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCljS7pAximGYkpWZStDJwaeN2P_FZN6KD_rJ048mIqp7Ga07aLII3i2nR_WmbHPXK2m40oX4OzP2jV3cpZH3K7qgITe40t7Dhzpv2YTx7LxzQGx_j-v5AafV7nqbK8iss9QiA5vHI9gmK0fB6_RUGKzpIc8y5Vz6oE_jn3zY7xwvabRPMxuTwTcSTZ0sFRFO_6g2Nzb78o9tFfiw6u-fegQxDqZhNJfw0XMC3nZZsPSr8Q5yH0OBc2En3uo4hM_1Ngm3A9iULqwaR_',
        ),
      ],
    );
  }
}

class QuickActionData {
  const QuickActionData({
    required this.label,
    required this.iconKey,
    required this.toneKey,
  });

  final String label;
  final String iconKey;
  final String toneKey;
}

class TopSellerData {
  const TopSellerData({
    required this.name,
    required this.category,
    required this.soldCount,
    required this.imageUrl,
  });

  final String name;
  final String category;
  final int soldCount;
  final String imageUrl;
}
