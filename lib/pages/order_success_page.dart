import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petshop_app/models/order_model.dart';
import 'package:petshop_app/pages/home_page.dart';

const Color _primaryColor = Color(0xFF4CAF50);
const Color _backgroundColor = Color(0xFFF5F5F5);

class OrderSuccessPage extends StatefulWidget {
  final OrderModel order;

  const OrderSuccessPage({
    super.key,
    required this.order,
  });

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),
                  _buildSuccessIcon(),
                  const SizedBox(height: 32),
                  _buildSuccessTitle(),
                  const SizedBox(height: 16),
                  _buildSuccessMessage(),
                  const SizedBox(height: 40),
                  _buildOrderDetails(),
                  const SizedBox(height: 40),
                  _buildHomeButton(context),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: _primaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: _primaryColor.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(
          Icons.check_circle,
          size: 80,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSuccessTitle() {
    return Text(
      'Pesanan Berhasil!',
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: _primaryColor,
      ),
    );
  }

  Widget _buildSuccessMessage() {
    return Text(
      'Terima kasih telah berbelanja di PetShop',
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: 16,
        color: Colors.grey.shade600,
      ),
    );
  }

  Widget _buildOrderDetails() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detail Pesanan',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              'Nomor Pesanan:',
              widget.order.orderId,
              isBold: true,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Produk:',
              widget.order.productName,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Jumlah:',
              '${widget.order.quantity} × Rp ${widget.order.productPrice.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Total Harga:',
              'Rp ${widget.order.totalPrice.toStringAsFixed(0)}',
              valueColor: _primaryColor,
              isBold: true,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Nama Pembeli:',
              widget.order.buyerName,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Nomor HP:',
              widget.order.buyerPhone,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Alamat:',
              widget.order.buyerAddress,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              'Metode Pembayaran:',
              widget.order.paymentMethod,
            ),
            if (widget.order.notes.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildDetailRow(
                'Catatan:',
                widget.order.notes,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    Color valueColor = const Color(0xFF212121),
    bool isBold = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: valueColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHomeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: _primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const HomePage()),
            (route) => false,
          );
        },
        child: Text(
          'Kembali ke Home',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
