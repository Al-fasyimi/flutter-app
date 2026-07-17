import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatefulWidget {
  final List<Pesanan> pesananList;
  const HistoryScreen({super.key, required this.pesananList});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> with SingleTickerProviderStateMixin {
  late TabController tabController;
  final formatRupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('Riwayat Pesanan', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800)),
        bottom: TabBar(
          controller: tabController,
          labelColor: AppTheme.primary,
          unselectedLabelColor: AppTheme.textGrey,
          indicatorColor: AppTheme.primary,
          labelStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13),
          tabs: const [Tab(text: 'Aktif'), Tab(text: 'Selesai'), Tab(text: 'Dibatalkan')],
        ),
      ),
      body: widget.pesananList.isEmpty
          ? _emptyState()
          : TabBarView(
              controller: tabController,
              children: [
                _buildList(widget.pesananList.where((p) => p.status == 'aktif').toList()),
                _buildList(widget.pesananList.where((p) => p.status == 'selesai').toList()),
                _buildList(widget.pesananList.where((p) => p.status == 'dibatalkan').toList()),
              ],
            ),
    );
  }

  Widget _emptyState() {
    // dummy example data if empty
    final dummyPesanan = [
      Pesanan(
        id: 'INV-20250718-001',
        items: [],
        total: 125000,
        tanggalPesan: DateTime.now().subtract(const Duration(days: 1)),
        status: 'aktif',
        metodePembayaran: 'DANA',
      ),
      Pesanan(
        id: 'INV-20250715-032',
        items: [],
        total: 85000,
        tanggalPesan: DateTime.now().subtract(const Duration(days: 5)),
        status: 'selesai',
        metodePembayaran: 'Transfer',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
          child: Column(
            children: [
              Icon(Icons.info_outline_rounded, color: AppTheme.primary, size: 28),
              SizedBox(height: 8),
              Text('Contoh Riwayat', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
              Text('Setelah checkout, pesananmu akan muncul di sini', textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppTheme.textGrey)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...dummyPesanan.map((p) => _orderCard(p)),
      ],
    );
  }

  Widget _buildList(List<Pesanan> list) {
    if (list.isEmpty) {
      return Center(child: Text('Tidak ada pesanan ${tabController.index == 0 ? 'aktif' : tabController.index == 1 ? 'selesai' : 'dibatalkan'}', style: GoogleFonts.plusJakartaSans(color: AppTheme.textGrey)));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: list.length,
      itemBuilder: (c, i) => _orderCard(list[i]),
    );
  }

  Widget _orderCard(Pesanan p) {
    Color statusColor;
    String statusText;
    switch (p.status) {
      case 'aktif':
        statusColor = AppTheme.primary;
        statusText = 'Sedang Disewa';
        break;
      case 'selesai':
        statusColor = AppTheme.success;
        statusText = 'Selesai';
        break;
      default:
        statusColor = AppTheme.error;
        statusText = 'Dibatalkan';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(p.id, style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)), child: Text(statusText, style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: statusColor))),
          ]),
          const SizedBox(height: 6),
          Text(DateFormat('dd MMM yyyy • HH:mm', 'id_ID').format(p.tanggalPesan), style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
          const Divider(height: 20),
          Row(children: [
            Container(width: 48, height: 48, decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.inventory_2_outlined, size: 20, color: AppTheme.textGrey)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.items.isEmpty ? 'Paket Tenda 2 Orang + Carrier' : '${p.items.length} item alat camping', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600)),
              Text('Metode: ${p.metodePembayaran}', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
            ])),
            Text(formatRupiah.format(p.total), style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.primary)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), side: const BorderSide(color: AppTheme.border)), child: Text('Detail', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600)))),
            const SizedBox(width: 10),
            Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0), child: Text(p.status == 'aktif' ? 'Hubungi' : 'Sewa Lagi', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700)))),
          ]),
        ],
      ),
    );
  }
}
