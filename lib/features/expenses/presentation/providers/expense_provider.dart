import 'package:flutter/material.dart';

import '../../domain/entities/expense_entity.dart';
import '../../domain/usecases/get_expenses_usecase.dart';
import '../../domain/usecases/create_expense_usecase.dart';
import '../../domain/usecases/update_expense_usecase.dart';
import '../../domain/usecases/delete_expense_usecase.dart';

class ExpenseProvider extends ChangeNotifier {
  final GetExpensesUsecase _getExpensesUsecase;
  final CreateExpenseUsecase _createExpenseUsecase;
  final UpdateExpenseUsecase _updateExpenseUsecase;
  final DeleteExpenseUsecase _deleteExpenseUsecase;

  ExpenseProvider({
    required GetExpensesUsecase getExpensesUsecase,
    required CreateExpenseUsecase createExpenseUsecase,
    required UpdateExpenseUsecase updateExpenseUsecase,
    required DeleteExpenseUsecase deleteExpenseUsecase,
  })  : _getExpensesUsecase = getExpensesUsecase,
        _createExpenseUsecase = createExpenseUsecase,
        _updateExpenseUsecase = updateExpenseUsecase,
        _deleteExpenseUsecase = deleteExpenseUsecase;

  bool isLoading = false;
  String? error;
  List<ExpenseEntity> expenses = [];

  double get total => expenses.fold(0.0, (sum, e) => sum + e.amount);

  /// Carga la lista de gastos desde la API (GET real).
  Future<void> fetchExpenses() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      expenses = await _getExpensesUsecase.call();
    } catch (e) {
      error = 'No se pudieron cargar los gastos. Verifica tu conexión.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Crea un gasto en la API (POST real) y refresca la lista.
  Future<bool> createExpense(ExpenseEntity expense) async {
    error = null;
    notifyListeners();

    try {
      await _createExpenseUsecase.call(expense);
      await fetchExpenses();
      return true;
    } catch (e) {
      error = 'No se pudo guardar el gasto.';
      notifyListeners();
      return false;
    }
  }

  /// Actualiza un gasto en la API (PUT real) y refresca la lista.
  Future<bool> updateExpense(String id, ExpenseEntity expense) async {
    error = null;
    notifyListeners();

    try {
      await _updateExpenseUsecase.call(id, expense);
      await fetchExpenses();
      return true;
    } catch (e) {
      error = 'No se pudo actualizar el gasto.';
      notifyListeners();
      return false;
    }
  }

  /// Elimina un gasto en la API (DELETE real).
  /// Optimista: lo quita de la lista de inmediato y revierte si falla.
  Future<bool> deleteExpense(String id) async {
    final backup = List<ExpenseEntity>.from(expenses);
    expenses = expenses.where((e) => e.id != id).toList();
    notifyListeners();

    try {
      await _deleteExpenseUsecase.call(id);
      return true;
    } catch (e) {
      expenses = backup;
      error = 'No se pudo eliminar el gasto.';
      notifyListeners();
      return false;
    }
  }
}
