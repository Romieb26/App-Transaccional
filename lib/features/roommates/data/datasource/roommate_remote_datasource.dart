import 'dart:convert';
import 'package:http/http.dart'as http;
import '../../../../core/network/api_client.dart';
import '../models/roommate_model.dart';

class RoommateRemoteDatasource {

  Future<List<RoommateModel>>
  getRoommates() async {

    final response = await http.get(

      Uri.parse(
        '${ApiClient.baseUrl}/roommates',
      ),
    );

    if (response.statusCode == 200) {

      final List data =
      jsonDecode(response.body);

      return data
          .map(
            (e) =>
            RoommateModel.fromJson(e),
      )
          .toList();
    }

    throw Exception(
      'Error loading roommates',
    );
  }

  Future<void> createRoommate(
      RoommateModel roommate,
      ) async {

    final response = await http.post(

      Uri.parse(
        '${ApiClient.baseUrl}/roommates',
      ),

      headers: {
        'Content-Type':
        'application/json',
      },

      body: jsonEncode(
        roommate.toJson(),
      ),
    );

    if (response.statusCode != 201) {

      throw Exception(
        'Error creating roommate',
      );
    }
  }

  Future<void> deleteRoommate(
      String id,
      ) async {

    final response =
    await http.delete(

      Uri.parse(
        '${ApiClient.baseUrl}/roommates/$id',
      ),
    );

    if (response.statusCode != 200) {

      throw Exception(
        'Error deleting roommate',
      );
    }
  }
}