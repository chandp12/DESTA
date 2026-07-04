import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petshop_app/services/auth_service.dart';

const String _logoImageUrl = 'https://images.unsplash.com/photo-1511044568932-338cba0ad803?auto=format&fit=crop&w=400&q=80';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final menuItems = [
      {'title': 'Profil Saya', 'icon': Icons.person_outline},
      {'title': 'Pesanan Saya', 'icon': Icons.receipt_long_outlined},
      {'title': 'Wishlist', 'icon': Icons.favorite_border},
      {'title': 'Alamat', 'icon': Icons.location_on_outlined},
      {'title': 'Voucher', 'icon': Icons.confirmation_num_outlined},
      {'title': 'Pengaturan', 'icon': Icons.settings_outlined},
      {'title': 'Bantuan', 'icon': Icons.help_outline},
      {'title': 'Logout', 'icon': Icons.logout},
    ];

    final quickAccess = [
      {'title': 'Voucher', 'subtitle': '2 aktif', 'icon': Icons.confirmation_num_outlined},
      {'title': 'Reward', 'subtitle': 'Gold', 'icon': Icons.emoji_events_outlined},
      {'title': 'Bantuan', 'subtitle': '24/7', 'icon': Icons.support_agent_outlined},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text('Profil', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF1F2937),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF2563EB)]),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.network(
                      _logoImageUrl,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.pets_rounded, color: Colors.white, size: 36),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user?.name ?? 'Pelanggan', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 4),
                        Text(user?.email ?? 'member@tokohewan.com', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(999)),
                          child: Text('Member Premium', style: GoogleFonts.poppins(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.18, children: [
              _buildStatCard('12', 'Pesanan'),
              _buildStatCard('8', 'Wishlist'),
              _buildStatCard('4', 'Voucher'),
              _buildStatCard('4.9', 'Rating'),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              height: 92,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: quickAccess.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final item = quickAccess[index];
                  return Container(
                    width: 120,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))]),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(item['icon'] as IconData, color: const Color(0xFF3B82F6)),
                      const SizedBox(height: 8),
                      Text(item['title'] as String, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                      Text(item['subtitle'] as String, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600)),
                    ]),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Aktivitas Terbaru', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1F2937))),
                const SizedBox(height: 10),
                _buildActivityRow(Icons.local_shipping_outlined, 'Pesanan dikirim', '2 jam lalu'),
                _buildActivityRow(Icons.favorite_border, 'Wishlist diperbarui', 'Kemarin'),
                _buildActivityRow(Icons.card_giftcard_outlined, 'Voucher baru tersedia', '3 hari lalu'),
              ]),
            ),
            const SizedBox(height: 16),
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)), child: Column(children: menuItems.map((item) => ListTile(leading: Icon(item['icon'] as IconData, color: const Color(0xFF3B82F6)), title: Text(item['title'] as String, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)), trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16), onTap: () {})).toList())),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(value, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF3B82F6))), const SizedBox(height: 4), Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600))]),
    );
  }

  Widget _buildActivityRow(IconData icon, String title, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFF3B82F6), size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)), Text(time, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600))])),
        ],
      ),
    );
  }
}
