import '../../domain/entities/roommate_entity.dart';

abstract class RoommateRepository {

  Future<List<RoommateEntity>>
  getRoommates();

  Future<void> createRoommate(
      RoommateEntity roommate,
      );

  Future<void> deleteRoommate(
      String id,
      );
}