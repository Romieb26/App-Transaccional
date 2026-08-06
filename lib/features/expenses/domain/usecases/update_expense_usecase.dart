import '../entities/expense_entity.dart';

import '../repositories/expense_repository.dart';

class UpdateExpenseUsecase {

  final ExpenseRepository repository;

  UpdateExpenseUsecase(
      this.repository,
      );

  Future<void> call(
      String id,
      ExpenseEntity expense,
      ) async {

    await repository.updateExpense(
      id,
      expense,
    );
  }
}