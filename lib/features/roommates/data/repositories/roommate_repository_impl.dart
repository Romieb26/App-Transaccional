import '../../domain/entities/roommate_entity.dart';

import '../../domain/repositories/roommate_repository.dart';

import '../datasource/roommate_remote_datasource.dart';

import '../models/roommate_model.dart';

class RoommateRepositoryImpl
    implements RoommateRepository {

  final RoommateRemoteDatasource
  datasource;

  RoommateRepositoryImpl(
      this.datasource,
      );

  @override
  Future<List<RoommateEntity>>
  getRoommates() async {

    return await datasource
        .getRoommates();
  }

  @override
  Future<void> createRoommate(
      RoommateEntity roommate,
      ) async {

    final model = RoommateModel(

      id: roommate.id,

      name: roommate.name,

      email: roommate.email,
    );

    await datasource
        .createRoommate(model);
  }

  @override
  Future<void> deleteRoommate(
      String id,
      ) async {

    await datasource
        .deleteRoommate(id);
  }
}