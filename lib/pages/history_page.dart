import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../model/transaction_model.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final trx = context.watch<WalletProvider>().transactions;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: ListView.builder(
        itemCount: trx.length,
        itemBuilder: (_, i) {
          final t = trx[i];
          return ListTile(
            leading: Icon(
              t.type == TransactionType.income
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
              color: t.type == TransactionType.income
                  ? Colors.green
                  : Colors.red,
            ),
            title: Text(t.title),
            subtitle:
                Text('${t.date.day}/${t.date.month}/${t.date.year}'),
            trailing: Text(
              '${t.type == TransactionType.income ? '+' : '-'}${t.amount}',
              style: TextStyle(
                color: t.type == TransactionType.income
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}
