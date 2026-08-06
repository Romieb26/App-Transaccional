import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../domain/entities/expense_entity.dart';

import '../providers/expense_provider.dart';

class AddExpensePage extends StatefulWidget {

  const AddExpensePage({
    super.key,
  });

  @override
  State<AddExpensePage> createState() =>
      _AddExpensePageState();
}

class _AddExpensePageState
    extends State<AddExpensePage> {

  final titleController =
  TextEditingController();

  final amountController =
  TextEditingController();

  final categoryController =
  TextEditingController();

  final paidByController =
  TextEditingController();

  bool _saving = false;

  Future<void> _submit() async {
    final amount = double.tryParse(amountController.text.trim());

    if (titleController.text.trim().isEmpty || amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Revisa el título y el monto.')),
      );
      return;
    }

    setState(() => _saving = true);

    final expense = ExpenseEntity(
      id: '',
      title: titleController.text.trim(),
      amount: amount,
      category: categoryController.text.trim(),
      paidBy: paidByController.text.trim(),
    );

    final ok = await context.read<ExpenseProvider>().createExpense(expense);

    if (!mounted) return;
    setState(() => _saving = false);

    if (ok) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo guardar el gasto.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Add Expense',
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller:
              titleController,

              decoration:
              const InputDecoration(

                labelText: 'Title',
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(

              controller:
              amountController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(

                labelText: 'Amount',
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(

              controller:
              categoryController,

              decoration:
              const InputDecoration(

                labelText: 'Category',
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(

              controller:
              paidByController,

              decoration:
              const InputDecoration(

                labelText: 'Paid By',
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                onPressed: _saving ? null : _submit,

                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Save Expense',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}