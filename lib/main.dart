// AL Fasyimi Outdoor - ANTI BOTTOM OVERFLOW FIX
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:device_preview/device_preview.dart';
import 'theme/app_theme.dart';
import 'screens/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      backgroundColor: const Color(0xFFF0F0F0),
      defaultDevice: Devices.ios.iPhone13ProMax,
      isToolbarVisible: true,
      builder: (context) => const AlFasyimiOutdoorApp(),
    ),
  );
}

class AlFasyimiOutdoorApp extends StatelessWidget {
  const AlFasyimiOutdoorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AL Fasyimi Outdoor',
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppTheme.background,
        colorScheme: const ColorScheme.light(
            primary: AppTheme.primary,
            secondary: AppTheme.accent,
            background: AppTheme.background,
            surface: Colors.white),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.6, curve: Curves.easeOut)));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.8, curve: Curves.elasticOut)));
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted)
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
              Color(0xFF1B4332),
              Color(0xFF2D6A4F),
              Color(0xFF40916C)
            ])),
        child: Stack(
          children: [
            Positioned(
                top: -80,
                right: -60,
                child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        shape: BoxShape.circle))),
            Positioned(
                bottom: -100,
                left: -80,
                child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.04),
                        shape: BoxShape.circle))),
            Center(
              child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(28),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 30,
                                        offset: const Offset(0, 10))
                                  ]),
                              child: const Icon(Icons.terrain_rounded,
                                  size: 52, color: Color(0xFF1B4332))),
                          const SizedBox(height: 24),
                          Text('AL FASYIMI',
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 2)),
                          Text('OUTDOOR',
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                  letterSpacing: 6)),
                          const SizedBox(height: 12),
                          Container(
                              width: 40,
                              height: 3,
                              decoration: BoxDecoration(
                                  color: AppTheme.accent,
                                  borderRadius: BorderRadius.circular(10))),
                          const SizedBox(height: 16),
                          Text('Sewa Alat Camping Premium • Batam',
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.8),
                                  letterSpacing: 0.5)),
                          const SizedBox(height: 80),
                          SizedBox(
                              width: 40,
                              height: 40,
                              child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white.withOpacity(0.6)))),
                        ]),
                  )),
            ),
            Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Center(
                    child: Text('© 2025 AL Fasyimi Adventure • v1.0.0',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: Colors.white.withOpacity(0.5))))),
          ],
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;
  final onboardingData = [
    {
      'title': 'Jelajahi Alam\nTanpa Ribet',
      'desc':
          'Sewa alat camping premium milik AL Fasyimi. Bersih, lengkap, siap pakai. Tinggal booking, kami antar.',
      'image':
          'https://images.unsplash.com/photo-1478131143081-80f7f84ca84d?w=800',
      'color': const Color(0xFF1B4332)
    },
    {
      'title': 'Paket Hemat\nUntuk Pemula',
      'desc':
          'Nggak punya alat sama sekali? Paket 2 orang lengkap mulai 120rb/hari. Sudah termasuk tenda, carrier, kompor, sleeping bag!',
      'image':
          'https://images.unsplash.com/photo-1504280390367-361c6d9f38f4?w=800',
      'color': const Color(0xFF2D6A4F)
    },
    {
      'title': 'Gratis Antar\nArea Batam Center',
      'desc':
          'Sewa >150rb gratis antar jemput. Kualitas terjamin, rating 4.9 dari 1.200+ penyewa. Petualangan nyaman, alam menanti!',
      'image':
          'https://images.unsplash.com/photo-1496545672447-f699b503d270?w=800',
      'color': const Color(0xFF40916C)
    },
  ];

  @override
  Widget build(BuildContext context) {
    // FIX OVERFLOW: Pakai LayoutBuilder + Flexible + SingleChildScrollView
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => currentIndex = i),
            itemCount: onboardingData.length,
            itemBuilder: (context, index) {
              final data = onboardingData[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(data['image'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) =>
                          Container(color: data['color'] as Color)),
                  Container(
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                        Colors.black.withOpacity(0.1),
                        Colors.black.withOpacity(0.7),
                        Colors.black.withOpacity(0.9)
                      ]))),
                  SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          physics: const NeverScrollableScrollPhysics(),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                                minHeight: constraints.maxHeight),
                            child: Padding(
                              padding: const EdgeInsets.all(28),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                      height: constraints.maxHeight * 0.35),
                                  Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.15),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.2))),
                                      child: Icon(
                                          index == 0
                                              ? Icons.terrain_rounded
                                              : index == 1
                                                  ? Icons.card_giftcard_rounded
                                                  : Icons
                                                      .local_shipping_rounded,
                                          color: Colors.white,
                                          size: 26)),
                                  const SizedBox(height: 20),
                                  Flexible(
                                      child: Text(data['title'] as String,
                                          style: GoogleFonts.plusJakartaSans(
                                              fontSize: 30,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                              height: 1.1))),
                                  const SizedBox(height: 12),
                                  // FIX: Text deskripsi dibungkus Flexible biar tidak overflow di iPhone SE
                                  Text(data['desc'] as String,
                                      style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14,
                                          color: Colors.white.withOpacity(0.85),
                                          height: 1.4)),
                                  SizedBox(
                                      height: constraints.maxHeight * 0.18),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
          // FIX OVERFLOW: Bottom controls pakai SafeArea + intrinsic height
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                        children: List.generate(
                            onboardingData.length,
                            (i) => AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.only(right: 8),
                                width: currentIndex == i ? 28 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                    color: currentIndex == i
                                        ? Colors.white
                                        : Colors.white.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(10))))),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        TextButton(
                            onPressed: () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const MainNavigation())),
                            child: Text('Lewati',
                                style: GoogleFonts.plusJakartaSans(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w600))),
                        const Spacer(),
                        Flexible(
                          child: GestureDetector(
                            onTap: () {
                              if (currentIndex == onboardingData.length - 1) {
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const MainNavigation()));
                              } else {
                                _pageController.nextPage(
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeOut);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 14),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 12,
                                        offset: const Offset(0, 6))
                                  ]),
                              child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                        child: Text(
                                            currentIndex ==
                                                    onboardingData.length - 1
                                                ? 'Mulai Petualangan'
                                                : 'Lanjut',
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.plusJakartaSans(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                color: AppTheme.primary))),
                                    const SizedBox(width: 6),
                                    const Icon(Icons.arrow_forward_rounded,
                                        size: 18, color: AppTheme.primary),
                                  ]),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
