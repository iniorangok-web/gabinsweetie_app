
import 'package:flutter/material.dart';

import '../models/gabin_product.dart';
import '../database/db_helper.dart';

class ProductFormPage extends StatefulWidget {
  final GabinProduct? product;

  const ProductFormPage({
    super.key,
    this.product,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;

  late String _selectedCategory;
  bool _isSaving = false;

  final List<String> _categories = [
    'Cookies & Cream',
    'Cokelat',
    'Stroberi',
    'Mangga',
    'Matcha',
  ];

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _nameController = TextEditingController(
      text: product?.name ?? '',
    );

    _priceController = TextEditingController(
      text: product?.price.toString() ?? '13000',
    );

    _stockController = TextEditingController(
      text: product?.stock.toString() ?? '',
    );

    _selectedCategory = product?.flavorCategory ?? 'Cookies & Cream';
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final product = GabinProduct(
        id: widget.product?.id ??
            'GBN-${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text.trim(),
        flavorCategory: _selectedCategory,
        price: int.parse(_priceController.text),
        stock: int.parse(_stockController.text),
        imagePath: widget.product?.imagePath ?? '',
      );

      if (_isEditing) {
        await DBHelper.updateProduct(product);
      } else {
        await DBHelper.insertProduct(product);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Produk berhasil diperbarui!'
                : 'Produk berhasil ditambahkan!',
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan produk: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Produk' : 'Tambah Produk',
        ),
        backgroundColor: const Color(0xFFE96A8D),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEditing ? 'Ubah Informasi Produk' : 'Informasi Produk',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B4B2A),
                ),
              ),
              const SizedBox(height: 20),

              const Text('Nama Produk'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('Masukkan nama produk'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama produk wajib diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              const Text('Varian Produk'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: _inputDecoration('Pilih varian'),
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),
              const Text('Harga Produk'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('Contoh: 13000'),
                validator: (value) {
                  final price = int.tryParse(value ?? '');
                  if (price == null || price <= 0) {
                    return 'Masukkan harga yang valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              const Text('Stok Produk'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _stockController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('Masukkan jumlah stok'),
                validator: (value) {
                  final stock = int.tryParse(value ?? '');
                  if (stock == null || stock < 0) {
                    return 'Masukkan stok yang valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE96A8D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isSaving
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          _isEditing ? 'Simpan Perubahan' : 'Simpan Produk',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.brown.shade100,
        ),
      ),
    );
  }
}
