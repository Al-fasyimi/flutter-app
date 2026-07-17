import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppTheme.background,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)]),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                                image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200'), fit: BoxFit.cover),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('AL Fasyimi', style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(20)),
                                  child: Text('PEMILIK • VERIFIED', style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.5)),
                                ),
                                const SizedBox(height: 8),
                                Row(children: [
                                  const Icon(Icons.star_rounded, size: 14, color: Color(0xFFFFD700)),
                                  const SizedBox(width: 4),
                                  Text('4.9 • 1.2rb penyewaan • Batam', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: Colors.white70)),
                                ]),
                              ]),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            _statCard('1.2rb+', 'Total Sewa'),
                            const SizedBox(width: 12),
                            _statCard('4.9', 'Rating'),
                            const SizedBox(width: 12),
                            _statCard('98%', 'Puas'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
                    child: Row(
                      children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppTheme.primarySoft, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.storefront_rounded, color: AppTheme.primary)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Toko AL Fasyimi Outdoor', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13)),
                          Text('Buka Setiap Hari 08.00 - 21.00 WIB • Sekupang, Batam', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
                        ])),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppTheme.textLight),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Pengaturan Akun', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textGrey)),
                  const SizedBox(height: 12),
                  _menuItem(Icons.person_outline_rounded, 'Edit Profil', 'Nama, foto, alamat'),
                  _menuItem(Icons.location_on_outlined, 'Alamat Saya', '3 alamat tersimpan'),
                  _menuItem(Icons.payment_rounded, 'Metode Pembayaran', 'DANA, OVO, Transfer'),
                  _menuItem(Icons.notifications_none_rounded, 'Notifikasi', 'Promo & status pesanan'),
                  const SizedBox(height: 20),
                  Text('Bantuan & Lainnya', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textGrey)),
                  const SizedBox(height: 12),
                  _menuItem(Icons.help_outline_rounded, 'Pusat Bantuan', 'FAQ & cara sewa'),
                  _menuItem(Icons.shield_outlined, 'Syarat & Ketentuan', 'Garanty AL Fasyimi'),
                  _menuItem(Icons.star_outline_rounded, 'Beri Rating', 'Dukung kami di Play Store'),
                  _menuItem(Icons.info_outline_rounded, 'Tentang Aplikasi', 'v1.0.0 • AL Fasyimi Outdoor'),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(colors: [Color(0xFFFFE0CC), Color(0xFFFFF0E5)]),
                      border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
                    ),
                    child: Row(
                      children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.headset_mic_rounded, color: AppTheme.accent)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Butuh Bantuan?', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700)),
                          Text('Chat langsung dengan AL Fasyimi di WhatsApp', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
                        ])),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(10)), child: Text('Chat WA', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.2))),
        child: Column(children: [
          Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 2),
          Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 10, color: Colors.white70, fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.border)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: AppTheme.surface2, borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 20, color: AppTheme.textDark)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600)),
            Text(subtitle, style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppTheme.textGrey)),
          ])),
          const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppTheme.textLight),
        ],
      ),
    );
  }
}
