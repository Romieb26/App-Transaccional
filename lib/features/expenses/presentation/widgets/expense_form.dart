import 'package:flutter/material.dart';

class ExpenseForm extends StatelessWidget {

  final TextEditingController titleController;

  final TextEditingController amountController;

  final TextEditingController categoryController;

  final TextEditingController paidByController;

  final VoidCallback onSave;

  const ExpenseForm({
    super.key,
    required this.titleController,
    required this.amountController,
    required this.categoryController,
    required this.paidByController,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        TextField(
          controller: titleController,

          decoration:
          const InputDecoration(
            labelText: 'Title',
          ),
        ),

        const SizedBox(height: 16),

        TextField(
          controller: amountController,

          keyboardType:
          TextInputType.number,

          decoration:
          const InputDecoration(
            labelText: 'Amount',
          ),
        ),

        const SizedBox(height: 16),

        TextField(
          controller:
          categoryController,

          decoration:
          const InputDecoration(
            labelText: 'Category',
          ),
        ),

        const SizedBox(height: 16),

        TextField(
          controller:
          paidByController,

          decoration:
          const InputDecoration(
            labelText: 'Paid By',
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(

          width: double.infinity,

          child: FilledButton(

            onPressed: onSave,

            child: const Text(
              'Save Expense',
            ),
          ),
        ),
      ],
    );
  }
}