import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';

class DetailScreen extends StatefulWidget {
  final AlatCamping alat;
  final Function(AlatCamping) onAddToCart;
  const DetailScreen({super.key, required this.alat, required this.onAddToCart});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int currentImage = 0;
  int jumlah = 1;
  DateTime tanggalMulai = DateTime.now().add(const Duration(days: 1));
  DateTime tanggalSelesai = DateTime.now().add(const Duration(days: 2));
  int selectedTab = 0; // 0 deskripsi, 1 spesifikasi, 2 ulasan

  int get durasi => tanggalSelesai.difference(tanggalMulai).inDays + 1;
  int get totalHarga => widget.alat.hargaPerHari * jumlah * durasi;

  @override
  Widget build(BuildContext context) {
    final formatRupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final formatTanggal = DateFormat('dd MMM yyyy', 'id_ID');

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 380,
            pinned: true,
            backgroundColor: AppTheme.background,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.textDark), onPressed: () => Navigator.pop(context)),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(backgroundColor: Colors.white, child: IconButton(icon: Icon(widget.alat.isFavorit ? Icons.favorite : Icons.favorite_border_rounded, color: widget.alat.isFavorit ? AppTheme.error : AppTheme.textDark), onPressed: () {})),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
                child: CircleAvatar(backgroundColor: Colors.white, child: IconButton(icon: const Icon(Icons.share_rounded, color: AppTheme.textDark), onPressed: () {})),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    onPageChanged: (i) => setState(() => currentImage = i),
                    itemCount: widget.alat.gambar.length,
                    itemBuilder: (c, i) => Image.network(widget.alat.gambar[i], fit: BoxFit.cover,
                      errorBuilder: (c,e,s)=> Container(color: AppTheme.surface2),
                    ),
                  ),
                  Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withOpacity(0.2), Colors.transparent, Colors.black.withOpacity(0.1)]))),
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(widget.alat.gambar.length, (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: currentImage == i ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(color: currentImage == i ? Colors.white : Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(10)),
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Kategori & Rating
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: AppTheme.primarySoft, borderRadius: BorderRadius.circular(10)),
                          child: Text(widget.alat.kategori.toUpperCase(), style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: AppTheme.primary, letterSpacing: 0.8)),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: Colors.amber.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                          child: Row(children: [
                            const Icon(Icons.star_rounded, size: 14, color: Color(0xFFFFB800)),
                            const SizedBox(width: 4),
                            Text('${widget.alat.rating} • ${widget.alat.totalUlasan} ulasan', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w600)),
                          ]),
                        ),
                        const Spacer(),
                        Row(children: [
                          Icon(Icons.inventory_2, size: 14, color: widget.alat.stok > 3 ? AppTheme.success : AppTheme.error),
                          const SizedBox(width: 4),
                          Text('Stok ${widget.alat.stok}', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600, color: widget.alat.stok > 3 ? AppTheme.success : AppTheme.error)),
                        ]),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(widget.alat.nama, style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.w800, height: 1.2, color: AppTheme.textDark)),
                    const SizedBox(height: 16),
                    // Harga
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(formatRupiah.format(widget.alat.hargaPerHari), style: GoogleFonts.plusJakartaSans(fontSize: 26, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                        Padding(padding: const EdgeInsets.only(bottom: 4), child: Text('/hari', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: AppTheme.textGrey))),
                        const SizedBox(width: 12),
                        if (widget.alat.hargaPaketAsli != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppTheme.error.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text('${formatRupiah.format(widget.alat.hargaPaketAsli)}', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppTheme.error, decoration: TextDecoration.lineThrough)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Fitur Chip
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.alat.fitur.map((f) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.border)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.check_circle_rounded, size: 14, color: AppTheme.primary),
                          const SizedBox(width: 6),
                          Text(f, style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600)),
                        ]),
                      )).toList(),
                    ),
                    const SizedBox(height: 24),
                    // Tab
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        children: [
                          _tabItem('Deskripsi', 0),
                          _tabItem('Spesifikasi', 1),
                          _tabItem('Ulasan', 2),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (selectedTab == 0)
                      Text(widget.alat.deskripsi, style: GoogleFonts.plusJakartaSans(fontSize: 14, height: 1.6, color: AppTheme.textGrey))
                    else if (selectedTab == 1)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(16)),
                        child: Text(widget.alat.spesifikasi, style: GoogleFonts.plusJakartaSans(fontSize: 13, height: 1.6)),
                      )
                    else
                      Column(
                        children: List.generate(3, (i) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(border: Border.all(color: AppTheme.border), borderRadius: BorderRadius.circular(16)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(radius: 18, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=${i+3}')),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Row(children: [
                                    Text('Rizky Aditya', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700)),
                                    const SizedBox(width: 6),
                                    const Icon(Icons.star_rounded, size: 12, color: Colors.amber),
                                    Text(' 5.0', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w700)),
                                  ]),
                                  const SizedBox(height: 4),
                                  Text('Alatnya bersih, wangi, lengkap. Owner AL Fasyimi ramah banget! Next mau sewa lagi.', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppTheme.textGrey, height: 1.4)),
                                ]),
                              ),
                            ],
                          ),
                        )),
                      ),
                    const SizedBox(height: 24),
                    // Pengaturan Sewa
                    Text('Atur Penyewaan', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppTheme.background, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: _datePicker('Mulai Sewa', tanggalMulai, true, formatTanggal)),
                              const SizedBox(width: 12),
                              Expanded(child: _datePicker('Selesai', tanggalSelesai, false, formatTanggal)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('Jumlah Unit', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600)),
                                Text('Stok tersedia ${widget.alat.stok}', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
                              ]),
                              Container(
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
                                child: Row(children: [
                                  IconButton(onPressed: jumlah > 1 ? () => setState(() => jumlah--) : null, icon: const Icon(Icons.remove_rounded, size: 18)),
                                  Container(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('$jumlah', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, fontSize: 16))),
                                  IconButton(onPressed: jumlah < widget.alat.stok ? () => setState(() => jumlah++) : null, icon: const Icon(Icons.add_rounded, size: 18)),
                                ]),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: AppTheme.primarySoft, borderRadius: BorderRadius.circular(14)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('$durasi hari x $jumlah unit', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                                Text(formatRupiah.format(totalHarga), style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        decoration: BoxDecoration(color: Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -4))]),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Total Bayar', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppTheme.textGrey)),
                Text(formatRupiah.format(totalHarga), style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                Text('$durasi hari • $jumlah unit', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textLight)),
              ]),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  widget.onAddToCart(widget.alat);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('${widget.alat.nama} ditambahkan ke keranjang', style: GoogleFonts.plusJakartaSans(color: Colors.white)),
                    backgroundColor: AppTheme.primary,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ));
                  Navigator.pop(context);
                },
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))]),
                  child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.shopping_bag_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text('Sewa Sekarang', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                  ])),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabItem(String label, int index) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(color: isSelected ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(10), boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)] : []),
          child: Center(child: Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: isSelected ? AppTheme.textDark : AppTheme.textGrey))),
        ),
      ),
    );
  }

  Widget _datePicker(String label, DateTime date, bool isStart, DateFormat fmt) {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(context: context, initialDate: date, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 90)));
        if (picked != null) setState(() => isStart ? tanggalMulai = picked : tanggalSelesai = picked);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.calendar_today_rounded, size: 14, color: AppTheme.primary),
            const SizedBox(width: 6),
            Text(fmt.format(date), style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700)),
          ]),
        ]),
      ),
    );
  }
}
