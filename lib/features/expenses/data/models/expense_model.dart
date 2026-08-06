import '../../domain/entities/expense_entity.dart';

class ExpenseModel extends ExpenseEntity {
  ExpenseModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.category,
    required super.paidBy,
  });

  factory ExpenseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ExpenseModel(
      id: json['id'].toString(),
      title: json['title'],
      amount: double.parse(
        json['amount'].toString(),
      ),
      category: json['category'],
      paidBy: json['paid_by'], // <-- cambio
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
      'paid_by': paidBy, // <-- cambio
    };
  }
}