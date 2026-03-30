import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services/decision_service.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'The Countback',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0A0A0A),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFC8FF47),
            brightness: Brightness.dark,
            primary: const Color(0xFFC8FF47),
            surface: const Color(0xFF141414),
          ),
          textTheme: GoogleFonts.dmSansTextTheme(
            ThemeData.dark().textTheme,
          ).copyWith(
            displayLarge: GoogleFonts.syne(
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
            displayMedium: GoogleFonts.syne(
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            bodyLarge: GoogleFonts.dmSans(
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            bodyMedium: GoogleFonts.dmSans(
              fontWeight: FontWeight.w400,
              color: Colors.white70,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC8FF47),
              foregroundColor: Colors.black,
              textStyle: GoogleFonts.syne(
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
