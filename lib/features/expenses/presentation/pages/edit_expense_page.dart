import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/expense_entity.dart';
import '../providers/expense_provider.dart';

class EditExpensePage extends StatefulWidget {
  final ExpenseEntity expense;

  const EditExpensePage({super.key, required this.expense});

  @override
  State<EditExpensePage> createState() => _EditExpensePageState();
}

class _EditExpensePageState extends State<EditExpensePage> {
  late final TextEditingController titleController;
  late final TextEditingController amountController;
  late final TextEditingController categoryController;
  late final TextEditingController paidByController;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.expense.title);
    amountController = TextEditingController(text: widget.expense.amount.toString());
    categoryController = TextEditingController(text: widget.expense.category);
    paidByController = TextEditingController(text: widget.expense.paidBy);
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    categoryController.dispose();
    paidByController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final amount = double.tryParse(amountController.text.trim());
    if (titleController.text.trim().isEmpty || amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Revisa el título y el monto.')),
      );
      return;
    }

    setState(() => _saving = true);

    final updated = ExpenseEntity(
      id: widget.expense.id,
      title: titleController.text.trim(),
      amount: amount,
      category: categoryController.text.trim(),
      paidBy: paidByController.text.trim(),
    );

    final ok = await context.read<ExpenseProvider>().updateExpense(widget.expense.id, updated);

    if (!mounted) return;
    setState(() => _saving = false);

    if (ok) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo actualizar el gasto.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('Editar gasto', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Título'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Monto'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: 'Categoría'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: paidByController,
              decoration: const InputDecoration(labelText: 'Pagado por'),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: FilledButton(
                onPressed: _saving ? null : _submit,
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Actualizar gasto'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
