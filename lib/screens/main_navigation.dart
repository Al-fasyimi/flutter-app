import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import '../data/dummy_data.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;
  List<ItemKeranjang> keranjang = [];
  List<Pesanan> pesananList = [];
  List<AlatCamping> wishlist = [];

  void addToCart(AlatCamping alat) {
    final now = DateTime.now().add(const Duration(days: 1));
    final existingIndex = keranjang.indexWhere((e) => e.alat.id == alat.id);
    if (existingIndex != -1) {
      setState(() => keranjang[existingIndex].jumlah++);
    } else {
      setState(() => keranjang.add(ItemKeranjang(
          alat: alat,
          jumlah: 1,
          tanggalMulai: now,
          tanggalSelesai: now.add(const Duration(days: 1)))));
    }
  }

  void toggleFavorite(AlatCamping alat) {
    final index = DummyData.alatList.indexWhere((e) => e.id == alat.id);
    if (index != -1) {
      setState(() {
        DummyData.alatList[index] = DummyData.alatList[index]
            .copyWith(isFavorit: !DummyData.alatList[index].isFavorit);
      });
    }
    final inWishlist = wishlist.any((e) => e.id == alat.id);
    if (inWishlist) {
      setState(() => wishlist.removeWhere((e) => e.id == alat.id));
    } else {
      setState(() => wishlist.add(alat.copyWith(isFavorit: true)));
    }
  }

  void handleCheckout() {
    if (keranjang.isEmpty) return;
    final total = keranjang.fold<int>(0, (s, e) => s + e.subtotal) +
        5000 +
        (keranjang.fold<int>(0, (s, e) => s + e.subtotal) > 150000 ? 0 : 15000);
    final newOrder = Pesanan(
      id: 'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      items: List.from(keranjang),
      total: total,
      tanggalPesan: DateTime.now(),
      status: 'aktif',
      metodePembayaran: 'DANA',
    );
    setState(() {
      pesananList.insert(0, newOrder);
      keranjang.clear();
      currentIndex = 3;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
              child: Text(
                  'Yeay! Pesanan berhasil. AL Fasyimi akan hubungi kamu.',
                  style: GoogleFonts.plusJakartaSans(
                      color: Colors.white, fontWeight: FontWeight.w600))),
        ]),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onAddToCart: addToCart, onToggleFavorite: toggleFavorite),
      WishlistScreen(
          wishlist: wishlist,
          onToggleFavorite: toggleFavorite,
          onAddToCart: addToCart),
      CartScreen(
        keranjang: keranjang,
        onAddJumlah: (item) => setState(() => item.jumlah++),
        onKurangJumlah: (item) => setState(
            () => item.jumlah > 1 ? item.jumlah-- : keranjang.remove(item)),
        onHapus: (item) => setState(() => keranjang.remove(item)),
        onCheckout: handleCheckout,
      ),
      HistoryScreen(pesananList: pesananList),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, -4))
          ],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (i) => setState(() => currentIndex = i),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: AppTheme.primary,
            unselectedItemColor: AppTheme.textLight,
            selectedLabelStyle: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w700, fontSize: 11),
            unselectedLabelStyle: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w500, fontSize: 11),
            elevation: 0,
            items: [
              const BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  activeIcon: Icon(Icons.home_rounded),
                  label: 'Beranda'),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_border_rounded),
                  activeIcon: Icon(Icons.favorite_rounded),
                  label: 'Wishlist'),
              BottomNavigationBarItem(
                icon: Stack(clipBehavior: Clip.none, children: [
                  const Icon(Icons.shopping_bag_outlined),
                  if (keranjang.isNotEmpty)
                    Positioned(
                        top: -6,
                        right: -6,
                        child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                color: AppTheme.accent, shape: BoxShape.circle),
                            child: Text('${keranjang.length}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w800)))),
                ]),
                label: 'Keranjang',
              ),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.receipt_long_rounded), label: 'Riwayat'),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.person_rounded), label: 'Profil'),
            ],
          ),
        ),
      ),
    );
  }
}
