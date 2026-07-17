import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data/dummy_data.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(AlatCamping) onAddToCart;
  final Function(AlatCamping) onToggleFavorite;
  const HomeScreen({super.key, required this.onAddToCart, required this.onToggleFavorite});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedKategori = 'semua';
  String searchQuery = '';
  final TextEditingController searchController = TextEditingController();

  List<AlatCamping> get filteredAlat {
    return DummyData.alatList.where((alat) {
      final matchKategori = selectedKategori == 'semua' || alat.kategori == selectedKategori;
      final matchSearch = searchQuery.isEmpty || alat.nama.toLowerCase().contains(searchQuery.toLowerCase());
      return matchKategori && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: false,
            backgroundColor: AppTheme.background,
            expandedHeight: 0,
            flexibleSpace: Padding(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: AppTheme.primaryGradient,
                        ),
                        child: const Icon(Icons.terrain, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Selamat Pagi, AL Fasyimi 👋', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppTheme.textGrey, fontWeight: FontWeight.w500)),
                            Text('Mau camping kemana hari ini?', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                          ],
                        ),
                      ),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
                        child: Stack(
                          children: [
                            const Center(child: Icon(Icons.notifications_none_rounded, size: 22)),
                            Positioned(top: 10, right: 10, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.accent, shape: BoxShape.circle))),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200'), fit: BoxFit.cover),
                          border: Border.all(color: AppTheme.border, width: 2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar Premium
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: TextField(
                      controller: searchController,
                      onChanged: (v) => setState(() => searchQuery = v),
                      decoration: InputDecoration(
                        hintText: 'Cari tenda, carrier, kompor...',
                        hintStyle: GoogleFonts.plusJakartaSans(color: AppTheme.textLight, fontSize: 14),
                        prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.textGrey),
                        suffixIcon: Container(
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.tune_rounded, color: Colors.white, size: 20),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Kategori
                SizedBox(
                  height: 46,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: DummyData.kategoriList.length,
                    itemBuilder: (ctx, i) {
                      final kat = DummyData.kategoriList[i];
                      return CategoryChip(
                        kategori: kat,
                        isSelected: selectedKategori == kat.id,
                        onTap: () => setState(() => selectedKategori = kat.id),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                const PromoBanner(),
                const SizedBox(height: 24),
                // Header Section Paket
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text('Paket Hemat', style: AppTheme.heading2.copyWith(fontSize: 20)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppTheme.accentLight, borderRadius: BorderRadius.circular(20)),
                        child: Text('BEST SELLER', style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: AppTheme.accentDark)),
                      ),
                      const Spacer(),
                      TextButton(onPressed: () => setState(() => selectedKategori = 'paket'), child: Text('Lihat Semua', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, color: AppTheme.primary))),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: DummyData.paketHemat.length,
                    itemBuilder: (ctx, i) {
                      final alat = DummyData.paketHemat[i];
                      return GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(alat: alat, onAddToCart: widget.onAddToCart))),
                        child: Container(
                          width: 300,
                          margin: const EdgeInsets.only(right: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: const LinearGradient(colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)]),
                            boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))],
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(8)),
                                        child: Text('HEMAT 30%', style: GoogleFonts.plusJakartaSans(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white)),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(alat.nama, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white, height: 1.2)),
                                      const Spacer(),
                                      Text('${NumberFormat.currency(locale: "id_ID", symbol: "Rp ", decimalDigits: 0).format(alat.hargaPerHari)}/hari',
                                          style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
                                    ],
                                  ),
                                ),
                              ),
                              ClipRRect(
                                borderRadius: const BorderRadius.horizontal(right: Radius.circular(20)),
                                child: Image.network(alat.gambar.first, width: 110, height: double.infinity, fit: BoxFit.cover,
                                  errorBuilder: (c,e,s)=> Container(width: 110, color: Colors.white10),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text('Terpopuler', style: AppTheme.heading2.copyWith(fontSize: 20)),
                      const SizedBox(width: 8),
                      const Icon(Icons.local_fire_department_rounded, color: AppTheme.accent, size: 20),
                      const Spacer(),
                      Text('${filteredAlat.length} produk', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppTheme.textGrey)),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.66,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final alat = filteredAlat[i];
                  return ProductCard(
                    alat: alat,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(alat: alat, onAddToCart: widget.onAddToCart))),
                    onFavoriteTap: () {
                      widget.onToggleFavorite(alat);
                      setState(() {});
                    },
                  );
                },
                childCount: filteredAlat.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}
