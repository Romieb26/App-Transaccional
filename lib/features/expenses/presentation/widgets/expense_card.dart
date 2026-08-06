import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/expense_entity.dart';
import '../providers/expense_provider.dart';

class ExpenseCard extends StatelessWidget {

  final ExpenseEntity expense;

  const ExpenseCard({
    super.key,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin:
      const EdgeInsets.only(
        bottom: 16,
      ),

      child: ListTile(

        leading: CircleAvatar(
          child: Text(
            expense.title[0],
          ),
        ),

        title: Text(
          expense.title,
        ),

        subtitle: Text(
          '${expense.category} • ${expense.paidBy}',
        ),

        trailing: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Text(
              '\$${expense.amount}',

              style: const TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            IconButton(

              onPressed: () async {

                await context
                    .read<ExpenseProvider>()
                    .deleteExpense(
                  expense.id,
                );
              },

              icon: const Icon(
                Icons.delete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}