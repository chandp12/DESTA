import 'package:flutter/material.dart';
import 'package:petshop_app/models/product_model.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  final Product product;
  final VoidCallback onTap;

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

  Widget _buildImage() {
    final imagePath = _getImagePath();
    
    if (imagePath.isNotEmpty) {
      // Use local asset image
      return Image.asset(
        imagePath,
        width: 88,
        height: 88,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.network(
            product.imageUrl,
            width: 88,
            height: 88,
            fit: BoxFit.cover,
          );
        },
      );
    } else {
      // Use network image from product
      return Image.network(
        product.imageUrl,
        width: 88,
        height: 88,
        fit: BoxFit.cover,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _buildImage(),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.category,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Rp ${product.price.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
