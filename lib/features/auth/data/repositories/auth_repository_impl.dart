import '../models/usermodel.dart';

class AuthRemoteDatasource {

  Future<UserModel> login(
      String email,
      String password,
      ) async {

    return UserModel(

      id: '1',

      name: 'Carlos',

      email: email,
    );
  }

  Future<UserModel> register(
      String name,
      String email,
      String password,
      ) async {

    return UserModel(

      id: '1',

      name: name,

      email: email,
    );
  }
}