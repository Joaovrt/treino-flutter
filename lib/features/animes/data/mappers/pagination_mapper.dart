import 'package:first_flutter_application/features/animes/data/models/pagination_model.dart';
import 'package:first_flutter_application/features/animes/domain/entities/pagination_entity.dart';

class PaginationMapper {
  static PaginationEntity toEntity(PaginationModel model) {
    return PaginationEntity(
      lastVisiblePage: model.lastVisiblePage,
      hasNextPage: model.hasNextPage,
      currentPage: model.currentPage,
      count: model.items.count,
      total: model.items.total,
      perPage: model.items.perPage,
    );
  }
}