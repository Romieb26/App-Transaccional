import 'dart:convert';

import 'package:http/http.dart'
as http;

import '../../../../core/network/api_client.dart';

import '../models/expense_model.dart';

class ExpenseRemoteDatasource {

  Future<List<ExpenseModel>>
  getExpenses() async {

    final response = await http.get(

      Uri.parse(
        '${ApiClient.baseUrl}/expenses',
      ),
    );

    if (response.statusCode == 200) {

      final decoded =
      jsonDecode(response.body);

      if (decoded is List) {

        return decoded
            .map(
              (e) =>
              ExpenseModel.fromJson(e),
        )
            .toList();
      }

      return [];
    }

    throw Exception(
      'Error loading expenses',
    );
  }

  Future<void> createExpense(
      ExpenseModel expense,
      ) async {

    await http.post(

      Uri.parse(
        '${ApiClient.baseUrl}/expenses',
      ),

      headers: {

        'Content-Type':
        'application/json',
      },

      body: jsonEncode(
        expense.toJson(),
      ),
    );
  }

  Future<void> updateExpense(
      ExpenseModel expense,
      ) async {

    await http.put(

      Uri.parse(
        '${ApiClient.baseUrl}/expenses/${expense.id}',
      ),

      headers: {

        'Content-Type':
        'application/json',
      },

      body: jsonEncode(
        expense.toJson(),
      ),
    );
  }

  Future<void> deleteExpense(
      String id,
      ) async {

    await http.delete(

      Uri.parse(
        '${ApiClient.baseUrl}/expenses/$id',
      ),
    );
  }
}