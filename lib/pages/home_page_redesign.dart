import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petshop_app/helpers/image_helper.dart';
import 'package:petshop_app/models/product_model.dart';
import 'package:petshop_app/pages/add_product_page.dart';
import 'package:petshop_app/pages/detail_page_redesign.dart';
import 'package:petshop_app/pages/profile_page_redesign.dart';
import 'package:petshop_app/services/api_service.dart';
import 'package:petshop_app/services/auth_service.dart';

const String _logoImageUrl = 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=400&q=80';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  bool _isLoading = true;
  List<Product> _products = [];
  List<Product> _favorites = [];
  List<Product> _cartItems = [];
  int _bottomNavIndex = 0;
  late PageController _bannerController;
  int _currentBannerIndex = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'Morning Brew Offer',
      'subtitle': 'Diskon espresso dan pastry spesial pagi ini',
      'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=80',
      'accent': const Color(0xFF6F4E37),
    },
    {
      'title': 'Latte Ritual',
      'subtitle': 'Nikmati caramel latte dan vanilla latte premium',
      'image': 'https://images.unsplash.com/photo-1517705008128-361805f42e86?auto=format&fit=crop&w=900&q=80',
      'accent': const Color(0xFFD2B48C),
    },
    {
      'title': 'Evening Chill',
      'subtitle': 'Tea, pastry, dan dessert untuk suasana santai',
      'image': 'https://images.unsplash.com/photo-1521305916504-4a1121188589?auto=format&fit=crop&w=900&q=80',
      'accent': const Color(0xFF3E2723),
    },
  ];

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Espresso', 'icon': '☕', 'color': const Color(0xFF6F4E37)},
    {'name': 'Americano', 'icon': '🫖', 'color': const Color(0xFFD2B48C)},
    {'name': 'Cappuccino', 'icon': '🥛', 'color': const Color(0xFFB8860B)},
    {'name': 'Latte', 'icon': '✨', 'color': const Color(0xFF8D6E63)},
    {'name': 'Mocha', 'icon': '🍫', 'color': const Color(0xFF795548)},
    {'name': 'Macchiato', 'icon': '🌟', 'color': const Color(0xFFA1887F)},
    {'name': 'Cold Brew', 'icon': '❄️', 'color': const Color(0xFF90CAF9)},
    {'name': 'Signature Coffee', 'icon': '🎯', 'color': const Color(0xFF6D4C41)},
    {'name': 'Non Coffee', 'icon': '🍵', 'color': const Color(0xFF81C784)},
    {'name': 'Tea', 'icon': '🍃', 'color': const Color(0xFF66BB6A)},
    {'name': 'Chocolate', 'icon': '🍬', 'color': const Color(0xFF5D4037)},
    {'name': 'Frappe', 'icon': '🧊', 'color': const Color(0xFF90A4AE)},
    {'name': 'Pastry', 'icon': '🥐', 'color': const Color(0xFFD7CCC8)},
    {'name': 'Cake', 'icon': '🍰', 'color': const Color(0xFFBCAAA4)},
    {'name': 'Snack', 'icon': '🍪', 'color': const Color(0xFF8D6E63)},
  ];

  @override
  void initState() {
    super.initState();
    _bannerController = PageController(viewportFraction: 0.92);
    _loadProducts();
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);
    final products = await _apiService.getProducts();
    if (!mounted) return;
    setState(() {
      _products = products;
      _isLoading = false;
    });
  }

  void _toggleFavorite(Product product) {
    setState(() {
      if (_favorites.any((item) => item.id == product.id)) {
        _favorites.removeWhere((item) => item.id == product.id);
      } else {
        _favorites.add(product);
      }
    });
  }

  void _addToCart(Product product) {
    setState(() {
      final existing = _cartItems.where((item) => item.id == product.id).toList();
      if (existing.isEmpty) {
        _cartItems.add(product);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} ditambahkan ke keranjang'),
        backgroundColor: const Color(0xFF6F4E37),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),
      body: _isLoading
          ? _buildLoadingView()
          : SafeArea(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _buildBodyForIndex(),
              ),
            ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _buildFab(),
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(color: Color(0xFF3B82F6)),
    );
  }

  Widget _buildBodyForIndex() {
    switch (_bottomNavIndex) {
      case 1:
        return _buildCategoriesView();
      case 2:
        return _buildWishlistView();
      case 3:
        return _buildCartView();
      case 4:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfilePage()));
        });
        return _buildHomeView();
      default:
        return _buildHomeView();
    }
  }

  Widget _buildHomeView() {
    final featuredProducts = _products.length > 4 ? _products.take(4).toList() : _products;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _logoImageUrl,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.pets_rounded, color: Color(0xFF3B82F6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, ${_authService.currentUser?.name ?? 'Pelanggan'}', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade600)),
                      Text('Coffee Shop', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      child: IconButton(icon: const Icon(Icons.local_cafe_rounded, color: Color(0xFF6F4E37)), onPressed: () => setState(() => _bottomNavIndex = 3)),
                    ),
                    if (_cartItems.isNotEmpty)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(color: Color(0xFFD2B48C), shape: BoxShape.circle),
                          child: Center(child: Text('${_cartItems.length}', style: GoogleFonts.poppins(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold))),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: _buildSearchBar()),
        SliverToBoxAdapter(child: _buildBanner()),
        SliverToBoxAdapter(child: _buildCategoryRow()),
        SliverToBoxAdapter(child: _buildSectionHeader('Produk Populer', 'Paling banyak dicari', () {})),
        SliverToBoxAdapter(child: _buildHorizontalProductList(featuredProducts)),
        SliverToBoxAdapter(child: _buildSectionHeader('Flash Sale', 'Belanja lebih hemat', () {})),
        SliverToBoxAdapter(child: _buildFeaturedPromo()),
        SliverToBoxAdapter(child: _buildSectionHeader('Rekomendasi untuk Anda', 'Disarankan sesuai kebutuhan', () {})),
        SliverToBoxAdapter(child: _buildProductGrid(_products)),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 8))],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Cari caramel latte, croissant, espresso...',
            hintStyle: GoogleFonts.poppins(color: Colors.grey.shade500, fontSize: 14),
            border: InputBorder.none,
            prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF6F4E37)),
            suffixIcon: const Icon(Icons.tune_rounded, color: Color(0xFFD2B48C)),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: SizedBox(
        height: 190,
        child: PageView.builder(
          controller: _bannerController,
          itemCount: _banners.length,
          onPageChanged: (index) => setState(() => _currentBannerIndex = index),
          itemBuilder: (context, index) {
            final banner = _banners[index];
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(banner['image'], fit: BoxFit.cover),
                    Container(color: Colors.black.withOpacity(0.28)),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(999)),
                            child: Text('Promo Hari Ini', style: GoogleFonts.poppins(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                          ),
                          const SizedBox(height: 8),
                          Text(banner['title'], style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(banner['subtitle'], style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Kategori Menu', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 12,
            children: _categories.map((category) {
              return InkWell(
                onTap: () => setState(() => _bottomNavIndex = 1),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: 100,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: Column(
                    children: [
                      CircleAvatar(radius: 24, backgroundColor: (category['color'] as Color).withOpacity(0.16), child: Text(category['icon'], style: const TextStyle(fontSize: 24))),
                      const SizedBox(height: 8),
                      Text(category['name'], textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF374151))),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF1F2937))),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
          TextButton(onPressed: onTap, child: Text('Lihat Semua', style: GoogleFonts.poppins(color: const Color(0xFF3B82F6), fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }

  Widget _buildHorizontalProductList(List<Product> products) {
    if (products.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 240,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return _buildProductTile(products[index], compact: true);
        },
      ),
    );
  }

  Widget _buildFeaturedPromo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF6F4E37), Color(0xFF3E2723)]),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Promo Hari Ini', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 6),
                  Text('Gratis topping premium untuk pesanan di atas Rp 100.000', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.local_offer_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<Product> products) {
    if (products.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Text('Belum ada produk', style: GoogleFonts.poppins(color: Colors.grey.shade600)),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.76),
        itemBuilder: (context, index) => _buildProductTile(products[index]),
      ),
    );
  }

  Widget _buildProductTile(Product product, {bool compact = false}) {
    final isFavorite = _favorites.any((item) => item.id == product.id);
    final imagePath = ImageHelper.getImagePath(product);

    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DetailPage(product: product, onChanged: _loadProducts))),
      child: Container(
        width: compact ? 160 : null,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 6))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                  child: imagePath.isNotEmpty
                      ? Image.asset(imagePath, height: compact ? 140 : 150, width: double.infinity, fit: BoxFit.cover)
                      : Image.network(product.imageUrl, height: compact ? 140 : 150, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: compact ? 140 : 150, color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported))),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () => _toggleFavorite(product),
                    child: CircleAvatar(radius: 16, backgroundColor: Colors.white, child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFF59E0B), size: 18)),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: const Color(0xFF1F2937))),
                  const SizedBox(height: 4),
                  Text(product.category, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 14, color: Color(0xFFD2B48C)),
                      const SizedBox(width: 4),
                      Text('4.8', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: Text('Rp ${product.price.toStringAsFixed(0)}', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: const Color(0xFF3B82F6)))),
                      InkWell(
                        onTap: () => _addToCart(product),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: const Color(0xFF6F4E37), borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white, size: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Menu & Kategori', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
          const SizedBox(height: 8),
          Text('Temukan minuman dan pastry favoritmu dengan cepat', style: GoogleFonts.poppins(color: Colors.grey.shade600)),
          const SizedBox(height: 18),
          Wrap(spacing: 12, runSpacing: 12, children: _categories.map((category) => Container(width: 156, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))]), child: Row(children: [CircleAvatar(radius: 18, backgroundColor: (category['color'] as Color).withOpacity(0.16), child: Text(category['icon'], style: const TextStyle(fontSize: 20))), const SizedBox(width: 10), Expanded(child: Text(category['name'], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)))]))).toList()),
        ],
      ),
    );
  }

  Widget _buildWishlistView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Wishlist', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
          const SizedBox(height: 8),
          Text('Menu favorit yang kamu simpan untuk dibeli nanti', style: GoogleFonts.poppins(color: Colors.grey.shade600)),
          const SizedBox(height: 18),
          if (_favorites.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Center(child: Text('Belum ada menu favorit', style: GoogleFonts.poppins(color: Colors.grey.shade600))),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.78),
              itemBuilder: (context, index) => _buildProductTile(_favorites[index]),
            ),
        ],
      ),
    );
  }

  Widget _buildCartView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Keranjang', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
          const SizedBox(height: 8),
          Text('Ringkasan pesanan kopi dan pastry Anda', style: GoogleFonts.poppins(color: Colors.grey.shade600)),
          const SizedBox(height: 18),
          if (_cartItems.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Center(child: Text('Keranjang masih kosong', style: GoogleFonts.poppins(color: Colors.grey.shade600))),
            )
          else
            Column(
              children: _cartItems.map((product) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Row(children: [ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network(product.imageUrl, width: 72, height: 72, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 72, height: 72, color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported)))), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)), Text(product.category, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600)), const SizedBox(height: 6), Text('Rp ${product.price.toStringAsFixed(0)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF3B82F6)))])), IconButton(onPressed: () => setState(() => _cartItems.removeWhere((item) => item.id == product.id)), icon: const Icon(Icons.delete_outline, color: Color(0xFFF43F5E)))]))).toList(),
            ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Subtotal', style: GoogleFonts.poppins(color: Colors.grey.shade600)), Text('Rp ${_cartItems.fold<double>(0, (sum, item) => sum + item.price).toStringAsFixed(0)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))]),
                const SizedBox(height: 12),
                SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _cartItems.isEmpty ? null : () { Navigator.of(context).push(MaterialPageRoute(builder: (_) => DetailPage(product: _cartItems.first, onChanged: _loadProducts))); }, icon: const Icon(Icons.payment_rounded), label: const Text('Checkout'))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return NavigationBar(
      selectedIndex: _bottomNavIndex,
      onDestinationSelected: (index) => setState(() => _bottomNavIndex = index),
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFD2B48C),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.category_rounded), label: 'Menu'),
        NavigationDestination(icon: Icon(Icons.favorite_rounded), label: 'Wishlist'),
        NavigationDestination(icon: Icon(Icons.shopping_cart_rounded), label: 'Cart'),
        NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
      ],
    );
  }

  Widget _buildFab() {
    return FloatingActionButton.extended(
      heroTag: 'add-product',
      onPressed: () async {
        final result = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => const AddProductPage()));
        if (result == true) {
          await _loadProducts();
        }
      },
      backgroundColor: const Color(0xFF6F4E37),
      foregroundColor: Colors.white,
      icon: const Icon(Icons.coffee_rounded),
      label: Text('Tambah Menu', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
    );
  }
}
