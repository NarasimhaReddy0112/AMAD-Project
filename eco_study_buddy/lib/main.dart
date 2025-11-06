import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/eco_colors.dart';
import 'screens/auth_screen.dart';
import 'providers/user_provider.dart';
import 'providers/session_provider.dart';

void main() {
  runApp(const EcoStudyBuddyApp());
}

class EcoStudyBuddyApp extends StatelessWidget {
  const EcoStudyBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => SessionProvider()),
      ],
      child: MaterialApp(
        title: 'Eco Study Buddy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          primaryColor: EcoColors.primaryGreen,
          scaffoldBackgroundColor: EcoColors.background,
          appBarTheme: AppBarTheme(
            backgroundColor: EcoColors.primaryGreen,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
            titleTextStyle: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          textTheme: GoogleFonts.poppinsTextTheme().apply(
            bodyColor: EcoColors.textPrimary,
            displayColor: EcoColors.textPrimary,
          ),
          cardTheme: CardThemeData(
            color: EcoColors.cardColor,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: EcoColors.primaryGreen,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: EcoColors.lightGreen,
            foregroundColor: Colors.white,
          ),
        ),
        home: const AuthScreen(),
      ),
    );
  }
}