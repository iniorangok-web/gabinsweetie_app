
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFE96A8D),
              size: 23,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.brown.shade400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF795548),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        title: const Text(
          'Profil Toko',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE96A8D),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Identitas toko.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    width: 95,
                    height: 95,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1E6),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.storefront,
                      size: 52,
                      color: Color(0xFFE96A8D),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Gabin Sweetie',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7B4B2A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '@gabinsweetie.tgt',
                    style: TextStyle(
                      color: Color(0xFFE96A8D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Renyah Gabinnya, Lumer Es Krimnya!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.brown,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Informasi Usaha',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B4B2A),
                ),
              ),
            ),

            const SizedBox(height: 14),

            _buildInfoCard(
              icon: Icons.store,
              title: 'Nama Usaha',
              value: 'Gabin Sweetie',
            ),

            _buildInfoCard(
              icon: Icons.camera_alt_outlined,
              title: 'Instagram',
              value: '@gabinsweetie.tgt',
            ),

            _buildInfoCard(
              icon: Icons.phone_outlined,
              title: 'WhatsApp',
              value: 'Belum ditambahkan',
            ),

            _buildInfoCard(
              icon: Icons.location_on_outlined,
              title: 'Alamat Toko',
              value: 'Belum ditambahkan',
            ),

            _buildInfoCard(
              icon: Icons.access_time,
              title: 'Jam Operasional',
              value: 'Belum ditambahkan',
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE3EA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xFFE96A8D),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Informasi toko dapat dilengkapi dan diperbarui sesuai data usaha.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF795548),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
