import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/dummy_data.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class WishlistScreen extends StatelessWidget {
  final List<AlatCamping> wishlist;
  final Function(AlatCamping) onToggleFavorite;
  final Function(AlatCamping) onAddToCart;

  const WishlistScreen({super.key, required this.wishlist, required this.onToggleFavorite, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    final favoritList = DummyData.alatList.where((e) => e.isFavorit).toList();
    final displayList = wishlist.isEmpty ? favoritList : wishlist;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('Wishlist Saya', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800)),
      ),
      body: displayList.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(width: 100, height: 100, decoration: BoxDecoration(color: AppTheme.surface2, shape: BoxShape.circle), child: const Icon(Icons.favorite_border_rounded, size: 40, color: AppTheme.textLight)),
                const SizedBox(height: 16),
                Text('Belum ada favorit', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700)),
                Text('Tap ❤️ untuk menyimpan', style: GoogleFonts.plusJakartaSans(color: AppTheme.textGrey, fontSize: 13)),
              ]),
            )
          : GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 100),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.66, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: displayList.length,
              itemBuilder: (ctx, i) {
                final alat = displayList[i];
                return ProductCard(
                  alat: alat,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(alat: alat, onAddToCart: onAddToCart))),
                  onFavoriteTap: () => onToggleFavorite(alat),
                );
              },
            ),
    );
  }
}
