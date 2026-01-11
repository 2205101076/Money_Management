import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/wallet_provider.dart';
import 'pages/login_page.dart';
import 'pages/currency_page.dart';
import 'pages/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WalletProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WalletProvider>(
      builder: (_, wallet, __) {
        Widget page;

        if (!wallet.isLoggedIn) {
          page = const LoginPage();
        } else if (!wallet.isSetupComplete) {
          page = const CurrencyPage();
        } else {
          page = const HomePage();
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: page,
        );
      },
    );
  }
}
