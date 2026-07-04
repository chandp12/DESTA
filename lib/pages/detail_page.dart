import 'package:flutter/material.dart';
import 'package:petshop_app/models/product_model.dart';
import 'package:petshop_app/pages/edit_product_page.dart';
import 'package:petshop_app/pages/order_page.dart';
import 'package:petshop_app/services/api_service.dart';

const String _logoImageUrl = 'https://images.unsplash.com/photo-1511044568932-338cba0ad803?auto=format&fit=crop&w=400&q=80';

class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.product,
    required this.onChanged,
  });

  final Product product;
  final Future<void> Function() onChanged;

  String _getImagePath() {
    final nameLower = product.name.toLowerCase();
    final categoryLower = product.category.toLowerCase();
    
    // Shampo Perawatan Kucing
    if (nameLower.contains('shampoo') && nameLower.contains('kucing')) {
      return 'lib/pages/assets/images/sampo kucing.jpeg';
    }
    // Royal Canin Kucing atau Makanan Kucing
    else if ((nameLower.contains('royal canin') && nameLower.contains('kucing')) ||
             (categoryLower.contains('kucing') && nameLower.contains('kucing'))) {
      return 'lib/pages/assets/images/makan kucing.jpeg';
    }
    // Makanan Anjing atau Puppy
    else if ((nameLower.contains('anjing') || nameLower.contains('puppy')) ||
             (categoryLower.contains('anjing'))) {
      return 'lib/pages/assets/images/makan dog.jpeg';
    }
    // Default: untuk produk lain
    return '';
  }

  Widget _buildProductImage() {
    final imagePath = _getImagePath();
    
    if (imagePath.isNotEmpty) {
      // Use local asset image
      return Image.asset(
        imagePath,
        height: 240,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.network(
            product.imageUrl,
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          );
        },
      );
    } else {
      // Use network image from product
      return Image.network(
        product.imageUrl,
        height: 240,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }
  }

  Future<void> _delete(BuildContext context) async {
    final api = ApiService();
    await api.deleteProduct(product.id);
    Navigator.of(context).pop();
    await onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: ClipOval(
            child: Image.network(
              _logoImageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.pets_rounded, color: Color(0xFF3B82F6)),
            ),
          ),
        ),
        title: Text(product.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.of(context).push<bool>(
                MaterialPageRoute(
                  builder: (_) => EditProductPage(product: product),
                ),
              );
              if (result == true) {
                await onChanged();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Hapus produk'),
                  content: Text('Yakin ingin menghapus ${product.name}?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      child: const Text('Hapus'),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await _delete(context);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: _buildProductImage(),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(product.category),
                  const SizedBox(height: 12),
                  Text(
                    'Rp ${product.price.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Deskripsi', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(product.description),
            const SizedBox(height: 24),
            Row(
              children: [
                const Icon(Icons.inventory_2_outlined),
                const SizedBox(width: 8),
                Text('Stok: ${product.stock} unit'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person_outline),
                const SizedBox(width: 8),
                Text('Pemilik: ${product.ownerName}'),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OrderPage(product: product),
                    ),
                  );
                },
                child: const Text(
                  'Pesan Sekarang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
