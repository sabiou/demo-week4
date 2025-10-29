import 'package:flutter/material.dart';

import 'pages/crypto_list_page.dart';

/// Point d'entrée de l'application Flutter.
class CryptoApp extends StatelessWidget {
  const CryptoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cours des cryptos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CryptoListPage(),
    );
  }
}
