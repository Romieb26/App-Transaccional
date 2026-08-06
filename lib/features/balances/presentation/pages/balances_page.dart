import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/balance_card.dart';
import '../providers/balance_provider.dart';
import '../../../expenses/presentation/providers/expense_provider.dart';
import '../../../roommates/presentation/providers/roommate_provider.dart';

class BalancesPage extends StatefulWidget {
  const BalancesPage({super.key});

  @override
  State<BalancesPage> createState() => _BalancesPageState();
}

class _BalancesPageState extends State<BalancesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final expenseProvider = context.read<ExpenseProvider>();
      final roommateProvider = context.read<RoommateProvider>();
      if (expenseProvider.expenses.isEmpty) expenseProvider.fetchExpenses();
      if (roommateProvider.roommates.isEmpty) roommateProvider.fetchRoommates();
    });
  }

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final roommateProvider = context.watch<RoommateProvider>();
    final balanceProvider = context.read<BalanceProvider>();

    final isLoading = expenseProvider.isLoading || roommateProvider.isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Balances', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Builder(
        builder: (_) {
          if (isLoading && (expenseProvider.expenses.isEmpty || roommateProvider.roommates.isEmpty)) {
            return const Center(child: CircularProgressIndicator());
          }

          if (roommateProvider.roommates.isEmpty) {
            return ListView(
              children: [
                const SizedBox(height: 120),
                Icon(Icons.groups_outlined, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 12),
                const Center(
                  child: Text('Agrega roomies para ver los balances', style: TextStyle(fontSize: 16)),
                ),
              ],
            );
          }

          final balances = balanceProvider.calculate(
            expenseProvider.expenses,
            roommateProvider.roommates,
          );

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: balances.length,
            itemBuilder: (context, index) => BalanceCard(balance: balances[index]),
          );
        },
      ),
    );
  }
}
