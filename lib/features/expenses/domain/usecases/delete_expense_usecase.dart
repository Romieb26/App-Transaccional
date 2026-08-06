import '../repositories/expense_repository.dart';

class DeleteExpenseUsecase {

  final ExpenseRepository repository;

  DeleteExpenseUsecase(
      this.repository,
      );

  Future<void> call(
      String id,
      ) async {

    await repository.deleteExpense(
      id,
    );
  }
}