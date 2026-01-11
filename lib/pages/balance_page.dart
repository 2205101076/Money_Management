import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';

class BalancePage extends StatelessWidget {
  final String currency;
  const BalancePage({super.key, required this.currency});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Saldo Awal')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Saldo ($currency)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final wallet = Provider.of<WalletProvider>(context, listen: false);
                wallet.setInitialBalance(double.parse(controller.text));
                wallet.finishSetup();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Selesai'),
            )
          ],
        ),
      ),
    );
  }
}
