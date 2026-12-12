
import 'package:flutter/material.dart';

import 'catalog_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class MainNavPage extends StatefulWidget {
  const MainNavPage({super.key});

  @override
  State<MainNavPage> createState() => _MainNavPageState();
}

class _MainNavPageState extends State<MainNavPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    CatalogPage(),
    Center(
      child: Text('Kasir & Pesanan (Siap Dikembangkan)'),
    ),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: const Color(0xFFFFF4E6),
        indicatorColor: const Color(0xFFE96A8D).withValues(
          alpha: 0.2,
        ),
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(
              Icons.storefront,
              color: Color(0xFFE96A8D),
            ),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.icecream_outlined),
            selectedIcon: Icon(
              Icons.icecream,
              color: Color(0xFFE96A8D),
            ),
            label: 'Menu Gabin',
          ),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale_outlined),
            selectedIcon: Icon(
              Icons.point_of_sale,
              color: Color(0xFFE96A8D),
            ),
            label: 'Kasir',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(
              Icons.person,
              color: Color(0xFFE96A8D),
            ),
            label: 'Profil Toko',
          ),
        ],
      ),
    );
  }
}
