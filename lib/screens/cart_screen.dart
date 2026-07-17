import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatefulWidget {
  final List<ItemKeranjang> keranjang;
  final Function(ItemKeranjang) onAddJumlah;
  final Function(ItemKeranjang) onKurangJumlah;
  final Function(ItemKeranjang) onHapus;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.keranjang,
    required this.onAddJumlah,
    required this.onKurangJumlah,
    required this.onHapus,
    required this.onCheckout,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final formatRupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  int get subtotal => widget.keranjang.fold(0, (sum, item) => sum + item.subtotal);
  int get biayaAdmin => subtotal > 0 ? 5000 : 0;
  int get biayaAntar => subtotal > 150000 ? 0 : 15000;
  int get total => subtotal + biayaAdmin + biayaAntar;

  @override
  Widget build(BuildContext context) {
    if (widget.keranjang.isEmpty) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(title: const Text('Keranjang')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(color: AppTheme.surface2, shape: BoxShape.circle),
                child: const Icon(Icons.shopping_bag_outlined, size: 48, color: AppTheme.textLight),
              ),
              const SizedBox(height: 20),
              Text('Keranjang Masih Kosong', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text('Yuk sewa alat camping untuk\npetualanganmu!', textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(color: AppTheme.textGrey)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => DefaultTabController.of(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                child: Text('Mulai Sewa', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('Keranjang (${widget.keranjang.length})', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Kosongkan Keranjang?'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')), TextButton(onPressed: () { Navigator.pop(context); }, child: const Text('Hapus'))])), icon: const Icon(Icons.delete_sweep_rounded))
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 200),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.primarySoft, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.primary.withOpacity(0.2))),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle), child: const Icon(Icons.local_shipping_rounded, size: 16, color: Colors.white)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Gratis Antar Jemput Batam Center!', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                Text('Untuk total sewa > Rp 150.000', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.primary)),
              ])),
            ]),
          ),
          const SizedBox(height: 16),
          ...widget.keranjang.map((item) => Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: AppTheme.cardDecoration,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(item.alat.gambar.first, width: 80, height: 80, fit: BoxFit.cover, errorBuilder: (c,e,s)=> Container(width:80,height:80,color: AppTheme.surface2))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.alat.nama, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, height: 1.2)),
                          const SizedBox(height: 4),
                          Text('${formatRupiah.format(item.alat.hargaPerHari)}/hari • ${item.durasiHari} hari', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
                          const SizedBox(height: 8),
                          Row(children: [
                            Container(
                              decoration: BoxDecoration(border: Border.all(color: AppTheme.border), borderRadius: BorderRadius.circular(10)),
                              child: Row(children: [
                                InkWell(onTap: () => widget.onKurangJumlah(item), child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.remove, size: 14))),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text('${item.jumlah}', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13))),
                                InkWell(onTap: () => widget.onAddJumlah(item), child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.add, size: 14))),
                              ]),
                            ),
                            const Spacer(),
                            Text(formatRupiah.format(item.subtotal), style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                          ]),
                          const SizedBox(height: 6),
                          Row(children: [
                            Icon(Icons.calendar_today, size: 10, color: AppTheme.textLight),
                            const SizedBox(width: 4),
                            Text('${DateFormat('dd MMM').format(item.tanggalMulai)} - ${DateFormat('dd MMM yyyy').format(item.tanggalSelesai)}', style: GoogleFonts.plusJakartaSans(fontSize: 10, color: AppTheme.textLight)),
                          ]),
                        ],
                      ),
                    ),
                    IconButton(onPressed: () => widget.onHapus(item), icon: const Icon(Icons.close_rounded, size: 18, color: AppTheme.textLight)),
                  ],
                ),
              )),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
            child: Column(
              children: [
                _rowBiaya('Subtotal (${widget.keranjang.length} item)', formatRupiah.format(subtotal)),
                const SizedBox(height: 10),
                _rowBiaya('Biaya Admin', formatRupiah.format(biayaAdmin)),
                const SizedBox(height: 10),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(children: [
                    Text('Biaya Antar', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppTheme.textGrey)),
                    const SizedBox(width: 6),
                    if (biayaAntar == 0) Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppTheme.success.withOpacity(0.1), borderRadius: BorderRadius.circular(6)), child: Text('GRATIS', style: GoogleFonts.plusJakartaSans(fontSize: 9, fontWeight: FontWeight.w800, color: AppTheme.success))),
                  ]),
                  Text(biayaAntar == 0 ? 'Gratis' : formatRupiah.format(biayaAntar), style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: biayaAntar == 0 ? AppTheme.success : AppTheme.textDark)),
                ]),
                const Divider(height: 24),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Total Bayar', style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w800)),
                  Text(formatRupiah.format(total), style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.border)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Metode Pembayaran', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Row(children: [
                _payMethod('DANA', true),
                _payMethod('OVO', false),
                _payMethod('Transfer', false),
                _payMethod('COD', false),
              ]),
            ]),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        decoration: BoxDecoration(color: Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, -6))]),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              Icon(Icons.verified_user_rounded, size: 14, color: AppTheme.success),
              const SizedBox(width: 6),
              Text('Pesanan kamu dilindungi AL Fasyimi Garanty', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.success, fontWeight: FontWeight.w600)),
            ]),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: widget.onCheckout,
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), shadowColor: AppTheme.primary.withOpacity(0.4)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Checkout • ${formatRupiah.format(total)}', style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700)),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowBiaya(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppTheme.textGrey)),
      Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget _payMethod(String label, bool selected) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primarySoft : AppTheme.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppTheme.primary : AppTheme.border, width: selected ? 1.5 : 1),
        ),
        child: Center(child: Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w700, color: selected ? AppTheme.primary : AppTheme.textGrey))),
      ),
    );
  }
}
