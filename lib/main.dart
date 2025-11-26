import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants.dart';
import 'providers/providers.dart';
import 'screens/screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget? _home;

  @override
  void initState() {
    super.initState();
    _checkBusinessSetup();
  }

  Future<void> _checkBusinessSetup() async {
    final prefs = await SharedPreferences.getInstance();
    final isSetup = prefs.getBool('business_setup') ?? false;
    setState(() {
      _home = isSetup ? MainScreen() : BusinessSetupScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_home == null) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BusinessProvider()),
        ChangeNotifierProvider(create: (_) => SalesProvider()),
        ChangeNotifierProvider(create: (_) => ExpensesProvider()),
      ],
      child: MaterialApp(
        title: 'Kasir Mini Pro',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            brightness: Brightness.light,
          ).copyWith(
            secondary: secondaryColor,
            tertiary: accentColor,
          ),
          fontFamily: fontFamily,
        ),
        home: _home,
      ),
    );
  }
}
