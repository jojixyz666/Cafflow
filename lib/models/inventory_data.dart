enum InventoryStockState { inStock, lowStock, outOfStock }

class InventoryCategory {
  const InventoryCategory({required this.id, required this.label});

  final String id;
  final String label;
}

class InventoryItem {
  const InventoryItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    required this.stockState,
    required this.stockText,
    required this.metaText,
  });

  final String id;
  final String name;
  final int price;
  final String imageUrl;
  final String categoryId;
  final InventoryStockState stockState;
  final String stockText;
  final String metaText;
}

class InventoryData {
  const InventoryData({required this.categories, required this.items});

  final List<InventoryCategory> categories;
  final List<InventoryItem> items;

  factory InventoryData.sample() {
    return const InventoryData(
      categories: [
        InventoryCategory(id: 'all', label: 'All Items'),
        InventoryCategory(id: 'foods', label: 'Foods'),
        InventoryCategory(id: 'drinks', label: 'Drinks'),
        InventoryCategory(id: 'electronics', label: 'Electronics'),
        InventoryCategory(id: 'others', label: 'Others'),
      ],
      items: [
        InventoryItem(
          id: 'arabica_dark_roast',
          name: 'Arabica Dark Roast',
          price: 125000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuBUXQfbkSacZuLKsgKM4_UZUPxfFUVeZsW8LKyq6wxfJkWFlcRt4NSrwpFR4uLMnXa8ZY3tI5zuqWec8uDXrYumSeeiCSTQhxjeUWHpnmCnSMAgUpMIUuqABpJFrxhKpCehU0Hl1uJzrICd1XFXOa_7t5eBpAi6-lkEjBgKghtp2dImgiUNyJ_Og9lQinHsQr09leLmVpktrupMUYPl9gVQd25Gkw7juaLpzgI-YhBOFx83t0EKCDXxM_Od4gJbFhArDMNpf4L5nmIp',
          categoryId: 'drinks',
          stockState: InventoryStockState.inStock,
          stockText: 'In Stock',
          metaText: '42 units remaining',
        ),
        InventoryItem(
          id: 'avocado_toast_special',
          name: 'Avocado Toast Special',
          price: 48000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDV-LzX-GLJjL6oY8KeMIS-ozTadVdAFhd2_c6Who5vkXhNGX709IzpvQ8ch6pSu1oQgasbk-D-IpuUex1SSshjbAuzNhwa_x1-bzKCucIhyFQ-aC9VeKoMw_8xhvmkY3v8NXmCbc4LLZ7_LBYlRihUWTSKZt-G9ihUCBmUo5ancR2omtfMSa8XhecdlFoB-hQhiCWy4zVipDR5Jb-QKYL1nAS3MspvgXRAgC6mutxati5e0ksr4wuYMCLS-S2Qbmw0BZqtrqFJimQb',
          categoryId: 'foods',
          stockState: InventoryStockState.lowStock,
          stockText: 'Low Stock',
          metaText: '5 units left',
        ),
        InventoryItem(
          id: 'signature_iced_tea',
          name: 'Signature Iced Tea',
          price: 22000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCT2vT5NFJ6N5vlNAYckwxa89ZaJYT4250TQUtmWE0ZBsAJEKDMBr1hs6pxARLthSNHPoCSOHNFJw7RzkuxTNnwElVZVYXwZqIld_ii5GSjihYdLpJUTAk1cIsq2iLE2P8Ph328tjguI1hOaDHx42i3AWaZA6vgJHJ_KjZKvE7ucSi86Bqx7BvQ3uzmleh11lQk7lfA369wmmmZwAbN7PbW1WyTkDQKJL0NUvKwfGM8LtYNZmcgFuu--rf8f2RnPp2NdI1xtqIY6nlf',
          categoryId: 'drinks',
          stockState: InventoryStockState.inStock,
          stockText: 'In Stock',
          metaText: '118 units remaining',
        ),
        InventoryItem(
          id: 'classic_wagyu_burger',
          name: 'Classic Wagyu Burger',
          price: 89000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDwi0OwxvgO7McvcbH47QKvdlN7toelVuK-NFzDoRwpToHBVf0xmqnZpr_rqDImKJ6Ze9C6_yEOEhw_rQyJYYFUPRCWbJAaM_bCIq0qXEK8Qit3251K3XC5em15jWKVltSdnvktWgIDQIQPxA_Eibs2t7FYvWuCrz38Qsn6J1QVqIu3NrO0HfRERbKfsYrFRpis8rN-r1eofEy-g1_uCA9Md5ZWq92Sy1DUgfV5TD5TDW73AN0Aq24-nZgf6GcXBTt4Gdi7CBgN7Ef0',
          categoryId: 'foods',
          stockState: InventoryStockState.inStock,
          stockText: 'In Stock',
          metaText: '18 units remaining',
        ),
        InventoryItem(
          id: 'espresso_shot',
          name: 'Espresso Shot',
          price: 15000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuApUOHQsq9xH4JIxxT2lcSPrXu4G21VistltWSSaTdkX3rC0TvjLkASx0cDuCGQiWgwjDalXATaHlxsuTG13yQya1ijxlP01Fyh3ViWYML-4MQD8FmSogVjR722Z-xoRwLQpUCtXB_yxFNX1ilLQf10WsYs1R0VEr9fD-l7M8dsVr0bF_ovheOCy-Hrpq3XcIM1wyTH-EDolTDu4xKdq_MjPbRwoDWWuiFiqkh0wO5x0lWhCA2LYrU2UD6HKQLArIWr6WCOVl19Cs-s',
          categoryId: 'drinks',
          stockState: InventoryStockState.outOfStock,
          stockText: 'Out of Stock',
          metaText: 'Restock required',
        ),
      ],
    );
  }
}
