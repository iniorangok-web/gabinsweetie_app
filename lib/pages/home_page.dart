
import 'package:flutter/material.dart';
import '../models/gabin_product.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color pink = Color(0xFFE96A8D);
  static const Color brown = Color(0xFF7B4B2A);
  static const Color cream = Color(0xFFFFF4E6);

  @override
  Widget build(BuildContext context) {
    final products = initialGabinProducts;

    final totalProducts = products.length;
    final totalStock = products.fold<int>(
      0,
      (total, product) => total + product.stock,
    );
    final lowStock = products.where(
      (product) => product.stock <= 5,
    ).length;

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: pink,
        foregroundColor: Colors.white,
        title: const Text(
          'Dashboard Admin',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Admin! 👋',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Selamat datang di Gabin Sweetie',
              style: TextStyle(color: Colors.brown.shade400),
            ),
            const SizedBox(height: 20),

            // Ringkasan penjualan
            _summaryCard(
              title: 'Total Penjualan',
              value: 'Rp 0',
              subtitle: 'Belum ada transaksi',
              icon: Icons.payments_outlined,
              color: pink,
            ),

            const SizedBox(height: 12),

            // Ringkasan lainnya
            Row(
              children: [
                Expanded(
                  child: _smallCard(
                    title: 'Total Produk',
                    value: '$totalProducts',
                    icon: Icons.icecream_outlined,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _smallCard(
                    title: 'Total Stok',
                    value: '$totalStock pcs',
                    icon: Icons.inventory_2_outlined,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _smallCard(
                    title: 'Pesanan',
                    value: '0',
                    icon: Icons.receipt_long_outlined,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _smallCard(
                    title: 'Stok Menipis',
                    value: '$lowStock',
                    icon: Icons.warning_amber_rounded,
                    color: Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Perhatian Stok Produk',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),
            const SizedBox(height: 12),

            ...products
                .where((product) => product.stock <= 5)
                .map(
                  (product) => Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFFFE0E8),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          color: pink,
                        ),
                      ),
                      title: Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      subtitle: Text('Sisa stok: ${product.stock} pcs'),
                      trailing: Text(
                        product.stock == 0 ? 'Habis' : 'Menipis',
                        style: TextStyle(
                          color: product.stock == 0
                              ? Colors.red
                              : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

            const SizedBox(height: 20),

            const Text(
              'Informasi Toko',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),
            const SizedBox(height: 10),

            Card(
              color: Colors.white,
              child: const ListTile(
                leading: Icon(Icons.storefront, color: pink, size: 30),
                title: Text(
                  'Gabin Sweetie',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('@gabinsweetie.tgt'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Icon(icon, color: Colors.white, size: 42),
        ],
      ),
    );
  }

  Widget _smallCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: brown,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.brown.shade400,
            ),
          ),
        ],
      ),
    );
  }
}
