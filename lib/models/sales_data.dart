enum ProductStockState { inStock, lowStock, outOfStock }

class ProductCategory {
  const ProductCategory({required this.id, required this.label});

  final String id;
  final String label;
}

class ProductItem {
  const ProductItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    required this.stockState,
    required this.stockLabel,
  });

  final String id;
  final String name;
  final int price;
  final String imageUrl;
  final String categoryId;
  final ProductStockState stockState;
  final String stockLabel;
}

class CartLine {
  const CartLine({required this.productId, required this.quantity});

  final String productId;
  final int quantity;

  CartLine copyWith({String? productId, int? quantity}) {
    return CartLine(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
    );
  }
}

class SalesData {
  const SalesData({
    required this.categories,
    required this.products,
    required this.initialCart,
  });

  final List<ProductCategory> categories;
  final List<ProductItem> products;
  final List<CartLine> initialCart;

  factory SalesData.sample() {
    return const SalesData(
      categories: [
        ProductCategory(id: 'all', label: 'All Items'),
        ProductCategory(id: 'coffee', label: 'Coffee'),
        ProductCategory(id: 'pastry', label: 'Pastry'),
        ProductCategory(id: 'non_coffee', label: 'Non-Coffee'),
        ProductCategory(id: 'merch', label: 'Merch'),
      ],
      products: [
        ProductItem(
          id: 'iced_caramel_latte',
          name: 'Iced Caramel Latte',
          price: 32000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuBh94ibWbx8RFGic_mh9VrnsCvoB9SnJu6QFxPgCCCzuHiKRPmWrAvd6DdQCKh4uGh2wkKj_884TUmLgCfv-yvfuX0mBn4hGsTEsk4lJufiKfzVxyMSP2NbpffATYDwEd7JzkXA3AJMaUsGfqvGXrVg3agyiTbeIJO-Xir-tFe3bWyIYujDMWsZuiP1vkkXuXYU42sBvIegt0jTTzpgQZZU1su4GkHOlhTkXQ3SRZ2n56WSlG_R6RN8PQaRWRBV-rmj7P16FGVjCZiH',
          categoryId: 'coffee',
          stockState: ProductStockState.inStock,
          stockLabel: 'In Stock',
        ),
        ProductItem(
          id: 'sprinkle_bloom_donut',
          name: 'Sprinkle Bloom Donut',
          price: 18000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAj4q17eW2wmeNrAPpcW1pKjnv8cZJj5RF49UYYZ_4LDTsxGkOKLNYOph3GkBWI9FjmZRpDMmoO9LfJbMhuw_FaHYVepSBiQVn6dBag-pfu2gbYvTaa3_9SP9dFU0Sse-2lhLo6udUWuzynrwSKgKkU24dBy6NdTvtOWp3uWU1x-Ej3z6gpaBRHi7A0JKGdSlz3qZf4HC1MYDo9Y8Tjo2FPF7nILpBgghL_8ZbfeD2P-m1Vod288m2BwDngI9yxMQGPdO-TJHDJaY_G',
          categoryId: 'pastry',
          stockState: ProductStockState.inStock,
          stockLabel: '12 Left',
        ),
        ProductItem(
          id: 'ceremonial_matcha',
          name: 'Ceremonial Matcha',
          price: 45000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCmXBhJu9vrjZ6hf_Kv2hmtlheBvmZ5tUEnXIF3guqOlSUgxJ8Hyz1GWFo0H8MxhsnRxO2Z4nQYWH3ZoplytughwgRLexWr3bbcJX4z9rZcHyf3eIoSyQBuqdWzc8oBeMqSGucP4op5dcXhX0fnRGyMAU7d5F-CPVENbxt7Mv7nrr4WcyNZQXQ4U9vhN0_UA7YXLro-GBDQFvTGToPJ2QkYMLmcXAQEapaj1YgcPZK7N4n1UiIvWZRtl-Yx14kC-IbEmr7ynR1wl-r8',
          categoryId: 'non_coffee',
          stockState: ProductStockState.outOfStock,
          stockLabel: 'Out of Stock',
        ),
        ProductItem(
          id: 'artisan_croissant',
          name: 'Artisan Croissant',
          price: 24000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuC7iTA4kCoHQPwsHRGnHtFRWM4LMK-v7mHJbkmPBJWXhAKty2XyDsCLtOROaLtdGKMBCyX0vGqkSpN0M1bSzEtqtFzxanL_FO0yMAtGvLQ2kQFdMX5scZGuXBcR7M4_xZ1dcRjeXiApa9109JiF5aX10-VOXlLs4WfI3y7g4weWuhSBfbfc1O9w-4y79qjIyTFKi6GFZkQc3IRFkgZONkXMEuKzidd-yWY6y7tceU0H-9aDS1sGv8TyJ6NxKHOgMZWWHeF_4sDqzGPX',
          categoryId: 'pastry',
          stockState: ProductStockState.lowStock,
          stockLabel: 'Low Stock',
        ),
        ProductItem(
          id: 'classic_lemon_tea',
          name: 'Classic Lemon Tea',
          price: 15000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCLSx0Ct428uzjBiJUl-zvUMvURN-RUA2ujtq4hSSU28iMBPudUsonkDFRFZZ8KwxAhsJX0JU946c5_p-p-I-6RomwQ4NAFYh-DOajPF_dzj6S8uVRxl-4JK1SPs6wtWfpzRAdFO649uYv2XFzHadQ-S724WNWSych1BMPe-4MVOvvXexUHygOW0iZZZdR57rlQuv0fG7MuRh9wdW6p6yw17y4dwvLATiM8dIGv319vvqhs9udCCvKoA3HLuox3YQ38vw6t_zr9xWwC',
          categoryId: 'non_coffee',
          stockState: ProductStockState.inStock,
          stockLabel: 'In Stock',
        ),
        ProductItem(
          id: 'morning_berry_bowl',
          name: 'Morning Berry Bowl',
          price: 38000,
          imageUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDu7ge3ULvUcmb3959xbZMFlfLJBp1XekWtBBg6a1ItrPIEgW-h32KM0EiNosGOfWTyiT738-oKA56WqUaaNBnic0KShRsjbUyjodgldM3LFjDYA13WsJWt3AvI1P8eQrfvbc-d1-1nBNckaoK8XThG9XUpNNNvtu1Nj_cawmhTCyCX6LG3qrKqir3MYMben0Uop6oRyRPsXxnMaPqAMkjXjcoX88rulXYxPO42gZ0vDmFt4kfrVWlF1MaTdpKHpLcBI9nOezU3D0_7',
          categoryId: 'non_coffee',
          stockState: ProductStockState.inStock,
          stockLabel: 'In Stock',
        ),
      ],
      initialCart: [
        CartLine(productId: 'iced_caramel_latte', quantity: 2),
        CartLine(productId: 'sprinkle_bloom_donut', quantity: 1),
      ],
    );
  }
}
