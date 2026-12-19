import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/favorit_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/tema.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoritProvider()..muat(),
      child: MaterialApp(
        title: 'Jelajah Riau',
        debugShowCheckedModeBanner: false,
        theme: temaAplikasi,
        home: const SplashScreen(),
      ),
    ),
  );
}
