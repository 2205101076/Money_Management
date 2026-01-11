import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import 'balance_page.dart';

class CurrencyPage extends StatelessWidget {
  const CurrencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencies = ['IDR','USD','EUR','JPY','SGD','MYR','AUD','GBP','CNY'];

    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Mata Uang')),
      body: ListView.builder(
        itemCount: currencies.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(currencies[i]),
          onTap: () {
            Provider.of<WalletProvider>(context, listen: false)
                .setCurrency(currencies[i]);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BalancePage(currency: currencies[i]),
              ),
            );
          },
        ),
      ),
    );
  }
}
