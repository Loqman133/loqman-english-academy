import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(LoqmanAcademyApp(prefs: prefs));
}

class LoqmanAcademyApp extends StatefulWidget {
  final SharedPreferences prefs;
  const LoqmanAcademyApp({super.key, required this.prefs});

  @override
  State<LoqmanAcademyApp> createState() => _LoqmanAcademyAppState();
}

class _LoqmanAcademyAppState extends State<LoqmanAcademyApp> {
  bool _isPashto = false;

  void _toggleLanguage() => setState(() => _isPashto = !_isPashto);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loqman English Academy',
      debugShowCheckedModeBanner: false,
      locale: _isPashto ? const Locale('ps', 'AF') : const Locale('en', 'US'),
      supportedLocales: const [Locale('en', 'US'), Locale('ps', 'AF')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          secondary: const Color(0xFF00897B),
        ),
        useMaterial3: true,
      ),
      home: MainDashboard(
        prefs: widget.prefs,
        isPashto: _isPashto,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}
