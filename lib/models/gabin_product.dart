class GabinProduct {
  final String id;
  final String name;
  final String flavorCategory;
  final int price;
  final int stock;
  final String imagePath;

  const GabinProduct({
    required this.id,
    required this.name,
    required this.flavorCategory,
    required this.price,
    required this.stock,
    required this.imagePath,
  });

  String get stockStatus {
    if (stock <= 0) return 'Habis';
    if (stock <= 5) return 'Menipis';
    return 'Aman';
  }
}

final List<GabinProduct> initialGabinProducts = [
  const GabinProduct(
    id: 'GBN-01',
    name: 'Ice Cream Gabin Choco Crunchy',
    flavorCategory: 'Cokelat',
    price: 8000,
    stock: 20,
    imagePath: 'assets/images/gabin_cokelat.png',
  ),
  const GabinProduct(
    id: 'GBN-02',
    name: 'Ice Cream Gabin Strawberry Sweetie',
    flavorCategory: 'Buah',
    price: 8000,
    stock: 15,
    imagePath: 'assets/images/gabin_stroberi.png',
  ),
  const GabinProduct(
    id: 'GBN-03',
    name: 'Ice Cream Gabin Vanilla Oreo',
    flavorCategory: 'Klasik',
    price: 9000,
    stock: 4,
    imagePath: 'assets/images/gabin_vanila.png',
  ),
  const GabinProduct(
    id: 'GBN-04',
    name: 'Ice Cream Gabin Matcha Latte',
    flavorCategory: 'Premium',
    price: 10000,
    stock: 3,
    imagePath: 'assets/images/gabin_matcha.png',
  ),
  const GabinProduct(
    id: 'GBN-05',
    name: 'Ice Cream Gabin Tiramisu Choco',
    flavorCategory: 'Premium',
    price: 10000,
    stock: 0,
    imagePath: 'assets/images/gabin_tiramisu.png',
  ),
  const GabinProduct(
    id: 'GBN-06',
    name: 'Ice Cream Gabin Taro Cheese',
    flavorCategory: 'Spesial',
    price: 9000,
    stock: 12,
    imagePath: 'assets/images/gabin_taro.png',
  ),
];