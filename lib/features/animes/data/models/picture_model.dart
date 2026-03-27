import 'package:first_flutter_application/features/animes/domain/entities/anime_types.dart';

class PictureModel extends AnimeImages {
  PictureModel({super.jpg, super.webp});

  factory PictureModel.fromJson(Map<String, dynamic> json) {
    return PictureModel(
      jpg: json['jpg'] != null ? AnimeImageType.fromJson(json['jpg']) : null,
      webp: json['webp'] != null ? AnimeImageType.fromJson(json['webp']) : null,
    );
  }
}