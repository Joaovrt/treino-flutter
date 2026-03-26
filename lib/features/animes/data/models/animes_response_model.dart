import 'anime_model.dart';
import 'pagination_model.dart';

class AnimesResponseModel {
  final List<AnimeModel> data;
  final PaginationModel pagination;

  const AnimesResponseModel({
    required this.data,
    required this.pagination,
  });

  factory AnimesResponseModel.fromJson(Map<String, dynamic> json) {
    return AnimesResponseModel(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => AnimeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((anime) => anime.toJson()).toList(),
      'pagination': pagination.toJson(),
    };
  }
}