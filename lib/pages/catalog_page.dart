
import 'package:flutter/material.dart';
import '../models/gabin_product.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  Color _badgeColor(String status) {
    switch (status) {
      case 'Aman':
        return Colors.green;
      case 'Menipis':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  String _formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        title: const Text(
          'Menu Ice Cream Gabin',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE96A8D),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pilihan Gabin Sweetie 🍦',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF7B4B2A),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${initialGabinProducts.length} varian tersedia',
                  style: TextStyle(color: Colors.brown.shade400),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: initialGabinProducts.length,
              itemBuilder: (context, index) {
                final item = initialGabinProducts[index];
                final status = item.stockStatus;

                return Card(
                  color: Colors.white,
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item.imagePath,
                            width: 85,
                            height: 85,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return Container(
                                width: 85,
                                height: 85,
                                color: const Color(0xFFFFF1E6),
                                child: const Icon(
                                  Icons.icecream,
                                  size: 40,
                                  color: Color(0xFFE96A8D),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF795548),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.flavorCategory,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.brown.shade400,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _formatPrice(item.price),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Color(0xFFE96A8D),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Stok: ${item.stock} pcs',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _badgeColor(status).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: _badgeColor(status),
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
