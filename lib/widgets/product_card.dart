import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/alat_camping.dart';
import '../theme/app_theme.dart';

class ProductCard extends StatelessWidget {
  final AlatCamping alat;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isGrid;

  const ProductCard({
    super.key,
    required this.alat,
    this.onTap,
    this.onFavoriteTap,
    this.isGrid = true,
  });

  @override
  Widget build(BuildContext context) {
    final formatRupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: AppTheme.cardDecoration,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: isGrid ? 1.15 : 1.6,
                  child: Image.network(
                    alat.gambar.first,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      color: AppTheme.surface2,
                      child: const Icon(Icons.image, color: AppTheme.textLight, size: 32),
                    ),
                  ),
                ),
                if (alat.isPaket)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: AppTheme.accentGradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.bolt, size: 12, color: Colors.white),
                          const SizedBox(width: 3),
                          Text('HEMAT 30%', style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10)],
                      ),
                      child: Icon(
                        alat.isFavorit ? Icons.favorite : Icons.favorite_border_rounded,
                        size: 18,
                        color: alat.isFavorit ? AppTheme.error : AppTheme.textGrey,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 14, color: Color(0xFFFFD700)),
                        const SizedBox(width: 3),
                        Text('${alat.rating}', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(width: 3),
                        Text('(${alat.totalUlasan})', style: GoogleFonts.plusJakartaSans(fontSize: 10, color: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: alat.kategori == 'paket' ? AppTheme.accentLight : AppTheme.primarySoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      alat.kategori.toUpperCase(),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                        color: alat.kategori == 'paket' ? AppTheme.accentDark : AppTheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    alat.nama,
                    maxLines: isGrid ? 2 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppTheme.textDark, height: 1.3),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.inventory_2_outlined, size: 12, color: alat.stok > 5 ? AppTheme.success : AppTheme.error),
                      const SizedBox(width: 4),
                      Text(
                        alat.stok > 5 ? 'Tersedia • ${alat.stok} unit' : 'Sisa ${alat.stok} unit!',
                        style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w500, color: alat.stok > 5 ? AppTheme.success : AppTheme.error),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (alat.hargaPaketAsli != null)
                              Text(
                                formatRupiah.format(alat.hargaPaketAsli),
                                style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.textLight, decoration: TextDecoration.lineThrough),
                              ),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(text: formatRupiah.format(alat.hargaPerHari), style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                                  TextSpan(text: '/hari', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.textGrey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.add, color: Colors.white, size: 18),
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
}
