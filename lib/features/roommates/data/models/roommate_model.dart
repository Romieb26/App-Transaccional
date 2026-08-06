import '../../domain/entities/roommate_entity.dart';

class RoommateModel
    extends RoommateEntity {

  RoommateModel({
    required super.id,
    required super.name,
    required super.email,
  });

  factory RoommateModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return RoommateModel(
      id: json['id'].toString(),
      name: json['name'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'name': name,
      'email': email,
    };
  }
}