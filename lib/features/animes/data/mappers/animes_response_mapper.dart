import 'package:first_flutter_application/features/animes/data/models/animes_response_model.dart';
import 'package:first_flutter_application/features/animes/data/mappers/anime_mapper.dart';
import 'package:first_flutter_application/features/animes/data/mappers/pagination_mapper.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';

class AnimesResponseMapper {
  static AnimesResponseEntity toEntity(AnimesResponseModel model) {
    return AnimesResponseEntity(
      data: model.data.map((animeModel) => AnimeMapper.toEntity(animeModel)).toList(),
      pagination: PaginationMapper.toEntity(model.pagination),
    );
  }
}