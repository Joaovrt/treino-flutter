import 'anime_entity.dart';
import 'pagination_entity.dart';

class AnimesResponseEntity {
  final List<AnimeEntity> data;
  final PaginationEntity pagination;

  const AnimesResponseEntity({
    required this.data,
    required this.pagination,
  });
}