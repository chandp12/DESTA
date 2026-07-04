import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petshop_app/helpers/image_helper.dart';
import 'package:petshop_app/models/product_model.dart';
import 'package:petshop_app/pages/edit_product_page.dart';
import 'package:petshop_app/pages/order_page_redesign.dart';
import 'package:petshop_app/services/api_service.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.product, required this.onChanged});

  final Product product;
  final Future<void> Function() onChanged;

  Future<void> _delete(BuildContext context) async {
    final api = ApiService();
    await api.deleteProduct(product.id);
    Navigator.of(context).pop();
    await onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = ImageHelper.getImagePath(product);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        title: Text(product.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () async { final result = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => EditProductPage(product: product))); if (result == true) await onChanged(); }, icon: const Icon(Icons.edit_outlined)),
          IconButton(onPressed: () async { final confirm = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(title: const Text('Hapus produk'), content: Text('Yakin ingin menghapus ${product.name}?'), actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: const Text('Hapus'))])); if (confirm == true) await _delete(context); }, icon: const Icon(Icons.delete_outline)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(tag: 'product-${product.id}', child: ClipRRect(borderRadius: BorderRadius.circular(26), child: imagePath.isNotEmpty ? Image.asset(imagePath, height: 260, width: double.infinity, fit: BoxFit.cover) : Image.network(product.imageUrl, height: 260, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 260, color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported))))),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 6))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Expanded(child: Text(product.name, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF1F2937)))) , Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(999)), child: Text(product.category, style: GoogleFonts.poppins(color: const Color(0xFF3B82F6), fontWeight: FontWeight.w600, fontSize: 11)))]),
                const SizedBox(height: 8),
                Row(children: [const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 18), const SizedBox(width: 4), Text('4.8 • 120 ulasan', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.grey.shade700))]),
                const SizedBox(height: 14),
                Text('Rp ${product.price.toStringAsFixed(0)}', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF3B82F6))),
              ]),
            ),
            const SizedBox(height: 18),
            _buildInfoCard('Deskripsi', product.description),
            const SizedBox(height: 12),
            _buildInfoCard('Spesifikasi', 'Kategori: ${product.category}\nStok: ${product.stock} unit\nPengiriman: 1–2 hari kerja'),
            const SizedBox(height: 12),
            _buildInfoCard('Informasi Stok', 'Produk tersedia dan siap dikirim. Pastikan alamat lengkap untuk pengiriman cepat.'),
            const SizedBox(height: 18),
            Row(children: [Expanded(child: FilledButton.icon(onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderPage(product: product))), icon: const Icon(Icons.shopping_bag_outlined), label: const Text('Beli Sekarang'))), const SizedBox(width: 12), OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite_border), label: const Text('Favorit'))]),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: const Color(0xFF1F2937))), const SizedBox(height: 8), Text(content, style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade700, height: 1.5))]),
    );
  }
}
