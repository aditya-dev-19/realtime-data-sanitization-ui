import 'package:flutter/material.dart';

// ✅ Import all pages (make sure these files exist under /lib/screens/)
import 'screens/landing_page.dart';
import 'screens/login_screen.dart';
import 'screens/registration_screen.dart';   // 👈 signup
import 'screens/dashboard_screen.dart';
import 'screens/threat_detection.dart';
import 'screens/forensic_analysis.dart';
import 'screens/encryption_settings.dart';
import 'screens/data_backup.dart';
import 'screens/compliance_page.dart';
import 'screens/alerts_page.dart';
import 'screens/profile_page.dart';
import 'screens/settings_page.dart';
import 'screens/help_support.dart';
import 'screens/reports_page.dart';
// import 'screens/home_screen.dart' hide RegistrationScreen;
import 'screens/history_screen.dart';        // 👈 Already added
import 'screens/system_status_screen.dart';  // ✅ NEWLY ADDED

void main() {
  runApp(const CyberSecurityApp());
}

class CyberSecurityApp extends StatelessWidget {
  const CyberSecurityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Cloud Security Dashboard",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),

      // ✅ Start at landing page
      initialRoute: '/',

      // ✅ Define all routes
      routes: {
        '/': (context) => const LandingPage(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const RegistrationScreen(),
        '/home': (context) => const RegistrationScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/threats': (context) => const ThreatDetectionScreen(),
        '/forensic': (context) => const ForensicAnalysisScreen(),
        '/encryption': (context) => const EncryptionSettingsScreen(),
        '/backup': (context) => const DataBackupScreen(),
        '/compliance': (context) => const ComplianceScreen(),
        '/alerts': (context) => const AlertsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/help': (context) => const HelpSupportScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/system_status': (context) => const SystemStatusScreen(), // ✅ NEW ROUTE
      },
    );
  }
}
