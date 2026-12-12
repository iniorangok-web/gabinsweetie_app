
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
    name: 'Ice Cream Gabin Cookies & Cream',
    flavorCategory: 'Cookies & Cream',
    price: 13000,
    stock: 20,
    imagePath: 'assets/images/gabin_cookies_cream.png',
  ),
  const GabinProduct(
    id: 'GBN-02',
    name: 'Ice Cream Gabin Cokelat',
    flavorCategory: 'Cokelat',
    price: 13000,
    stock: 20,
    imagePath: 'assets/images/gabin_cokelat.png',
  ),
  const GabinProduct(
    id: 'GBN-03',
    name: 'Ice Cream Gabin Stroberi',
    flavorCategory: 'Stroberi',
    price: 13000,
    stock: 20,
    imagePath: 'assets/images/gabin_stroberi.png',
  ),
  const GabinProduct(
    id: 'GBN-04',
    name: 'Ice Cream Gabin Mangga',
    flavorCategory: 'Mangga',
    price: 13000,
    stock: 20,
    imagePath: 'assets/images/gabin_mangga.png',
  ),
  const GabinProduct(
    id: 'GBN-05',
    name: 'Ice Cream Gabin Matcha',
    flavorCategory: 'Matcha',
    price: 13000,
    stock: 20,
    imagePath: 'assets/images/gabin_matcha.png',
  ),
];
