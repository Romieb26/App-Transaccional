import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.body,
  });

  /// JSONPlaceholder devuelve: { "userId": 1, "id": 1, "title": "...", "body": "..." }
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      // .toString() + int.parse defensivo: si algún endpoint devolviera
      // el id como String, esto evita el clásico
      // "type 'String' is not a subtype of type 'int'".
      id: int.parse(json['id'].toString()),
      userId: int.parse((json['userId'] ?? 0).toString()),
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': title,
      'body': body,
    };
  }

  factory PostModel.fromEntity(PostEntity entity) {
    return PostModel(
      id: entity.id,
      userId: entity.userId,
      title: entity.title,
      body: entity.body,
    );
  }
}
