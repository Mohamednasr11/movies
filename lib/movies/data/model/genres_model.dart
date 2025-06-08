import '../../domain/entities/geners.dart';

class GenresModel extends Genres {
  const GenresModel({
    required super.id,
    required super.name,
  });

  factory GenresModel.fromJson(Map<String, dynamic> json) {
    return GenresModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Genres toEntity() {
    return Genres(
      id: id,
      name: name,
    );
  }
}