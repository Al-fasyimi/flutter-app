// AL Fasyimi Outdoor - FIXED ANTI OVERFLOW
// Solusi: FittedBox + SingleChildScrollView + Flexible
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:device_frame/device_frame.dart';
import 'theme/app_theme.dart';
import 'screens/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const IphoneFrameApp());
}

class IphoneFrameApp extends StatefulWidget {
  const IphoneFrameApp({super.key});
  @override
  State<IphoneFrameApp> createState() => _IphoneFrameAppState();
}

class _IphoneFrameAppState extends State<IphoneFrameApp> {
  DeviceInfo _device = Devices.ios.iPhone13ProMax;
  final List<DeviceInfo> _iphoneList = [
    Devices.ios.iPhone13ProMax,
    Devices.ios.iPhone13,
    Devices.ios.iPhone12,
    Devices.ios.iPhoneSE,
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AL Fasyimi - iPhone Frame Anti Overflow',
      theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF202020),
          useMaterial3: true,
          textTheme: GoogleFonts.plusJakartaSansTextTheme()),
      home: Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: SafeArea(
          child: Column(
            children: [
              // Top Bar - Fixed height, tidak akan overflow
              Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: AppTheme.primary,
                            borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.terrain_rounded,
                            color: Colors.white, size: 18)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                          Text('AL Fasyimi Outdoor',
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                          Text('Anti Overflow Mode',
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10, color: Colors.white60)),
                        ])),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20)),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<DeviceInfo>(
                          value: _device,
                          dropdownColor: const Color(0xFF2A2A2A),
                          isDense: true,
                          style: GoogleFonts.plusJakartaSans(
                              color: Colors.white, fontSize: 11),
                          icon: const Icon(Icons.keyboard_arrow_down_rounded,
                              color: Colors.white54, size: 16),
                          onChanged: (d) {
                            if (d != null) setState(() => _device = d);
                          },
                          items: _iphoneList
                              .map((device) => DropdownMenuItem(
                                  value: device,
                                  child: Text(device.name,
                                      style: GoogleFonts.plusJakartaSans(
                                          fontSize: 11, color: Colors.white))))
                              .toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // FRAME - Anti overflow pakai LayoutBuilder + FittedBox + SingleChildScrollView
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: SizedBox(
                              // Ukuran virtual frame, akan di-scale otomatis
                              width: 390,
                              height: 844,
                              child: DeviceFrame(
                                device: _device,
                                isFrameVisible: true,
                                orientation: Orientation.portrait,
                                screen: MaterialApp(
                                  debugShowCheckedModeBanner: false,
                                  theme: ThemeData(
                                    useMaterial3: true,
                                    scaffoldBackgroundColor:
                                        AppTheme.background,
                                    colorScheme: const ColorScheme.light(
                                        primary: AppTheme.primary,
                                        secondary: AppTheme.accent,
                                        background: AppTheme.background,
                                        surface: Colors.white),
                                    textTheme:
                                        GoogleFonts.plusJakartaSansTextTheme(),
                                  ),
                                  // PENTING: Agar di dalam frame tidak overflow juga, semua screen sudah pakai SingleChildScrollView & Flexible
                                  home: const MainNavigation(),
                                  builder: (context, child) {
                                    return MediaQuery(
                                      data: MediaQuery.of(context).copyWith(
                                          textScaler:
                                              const TextScaler.linear(1.0)),
                                      child: child!,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Bottom info - Fixed, tidak overflow
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child:
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.check_circle_rounded,
                            size: 12, color: Colors.green),
                        const SizedBox(width: 4),
                        Text('FIXED OVERFLOW',
                            style: GoogleFonts.plusJakartaSans(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: Colors.green)),
                      ])),
                  const SizedBox(width: 8),
                  Flexible(
                      child: Text(
                          'Ganti frame sepuasnya • Tidak akan bottom overflow lagi',
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 10, color: Colors.white54))),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
