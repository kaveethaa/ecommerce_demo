import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/location_provider.dart';
import 'screens/zip_entry_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const KpnFreshApp());
}

class KpnFreshApp extends StatelessWidget {
  const KpnFreshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Farm Fresh',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const ZipEntryScreen(),
      ),
    );
  }
}
